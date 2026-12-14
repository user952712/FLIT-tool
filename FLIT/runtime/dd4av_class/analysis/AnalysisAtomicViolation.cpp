//
// Created by user on 2025/6/23.
//

#include "AnalysisAtomicViolation.h"

#include <mutex>

#include "iostream"
#include "util.h"
void AnalysisAtomicViolation::output(std::ostream & out) {
    out<<"--------------------av analysis:---------------------------"<<std::endl;
//    for (auto& av:av_mes) {
//        out<<"---------------av:------------------"<<std::endl;
//        auto& f = av.first.e1;
//        auto&s = av.first.e2;
//        auto& t = av.first.e3;
//        out<<"{"<<"<"<<(f->type?'W':'R')<<" "<<f->line<<">,";
//        out<<"<"<<(s->type?'W':'R')<<" "<<s->line<<">,";
//        out<<"<"<<(t->type?'W':'R')<<" "<<t->line<<">}"<<std::endl;
//        out<<"in bellow schedules :"<<std::endl;
//        for (int i = 0; i < av.second.sch.size(); ++i) {
//            auto& sch = av.second.sch[i];
//            out<<"{";
//            for (auto l:sch) {
//                out<<l<<",";
//            }
//            out<<"}"<<"with input:"<<std::endl;
//            prints_input_stream(av.second.input_file[i],out);
//            out<<std::endl;
//        }
//    }
    std::cout<<"----------------------summary:------------------"<<std::endl;
    for (auto& av:av_mes) {
        out<<"---------------av:------------------"<<std::endl;
        auto& f = av.first.e1;
        auto&s = av.first.e2;
        auto& t = av.first.e3;
        out<<"{"<<"<"<<(f->type?'W':'R')<<" "<<f->line<<">,";
        out<<"<"<<(s->type?'W':'R')<<" "<<s->line<<">,";
        out<<"<"<<(t->type?'W':'R')<<" "<<t->line<<">}"<<std::endl;
    }
    out<<"find av num:"<<av_mes.size()<<std::endl;
    out<<"-----------------------end---------------------------------"<<std::endl;
}

void AnalysisAtomicViolation::analysis(const RunMes &rm) {

    debugger<<"analysis"<<std::endl;

    // 添加静态去重集合
    static std::set<std::tuple<int, int, int>> globally_seen_avs;
    static std::mutex global_mutex;


    auto& schs = rm.act_sch;
    //按内存地址分组
    std::map<uint64_t,std::vector<event_it>> address_split;
//    std::vector<int> no_zero;
    for (auto&sch:schs) {
//        no_zero.emplace_back(sch->line);
        if(sch->type==event_t::R||sch->type==event_t::W){
            address_split[sch->address].emplace_back(sch);
        }
    }
    for (auto& add:address_split) {
        if (add.second.size() < 3) {
            continue;
        }
        for (int i = 0; i < add.second.size(); ++i) {
            auto first_fun = add.second[i]->tid;
            //定位到fun_latest函数最后一个位置
            while (i+1<add.second.size()&&first_fun==add.second[i+1]->tid){
                i++;
            }
            auto f_fun_latest = add.second[i];
            auto& f_m = f_fun_latest;
            auto s_i = i+1;
            //向后找  遍历所有事件，直到便利到first_fun;
            while (s_i<add.second.size()&&first_fun!=add.second[s_i]->tid){
                s_i++;
            }
            if (s_i<add.second.size()&&first_fun==add.second[s_i]->tid){
                auto f_t = f_m->type;
                auto thrid_m = add.second[s_i];
                auto thrid_t = thrid_m->type;
                for (int j = i+1; j < s_i; ++j) {
                    auto& s_m = add.second[j];
                    auto it = patterns.find({f_t,s_m->type,thrid_t});
                    if (it!=patterns.end()){
                        //才是原子性违背
                        //auto& av= av_mes[{f_fun_latest, add.second[j],add.second[s_i]}];
                        av_loc key = {f_fun_latest, add.second[j], add.second[s_i]};
                        // 新增去重检查
                        int line1 = key.e1->line;
                        int line2 = key.e2->line;
                        int line3 = key.e3->line;
                        auto av_key = std::make_tuple(line1, line2, line3);

                        {
                            std::lock_guard<std::mutex> lock(global_mutex);
                            if (globally_seen_avs.find(av_key) == globally_seen_avs.end()) {
                                globally_seen_avs.insert(av_key);
                                av_mes[key];  // 只添加新的唯一bug
                            }
                        }

                    }
                }
            }
        }
    }
}

