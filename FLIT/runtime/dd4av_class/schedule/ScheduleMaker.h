//
// Created by user on 2025/6/18.
//

#ifndef DD4AVCPP_SCHEDULEMAKER_H
#define DD4AVCPP_SCHEDULEMAKER_H
#include <string>
#include <map>
#include <set>
#include <cassert>
#include <iostream>
#include "vector"
#include "SkeletonMaker.h"
#include "SkeletonFiller.h"
#include "InterruptModuleFilter.h"
#include "RedundantScheduleFilter.h"
#include "RedundantScheduleGeneratationFilter.h"

template <typename T>
class ScheduleMaker {
    SkeletonMaker<T> sk;
    SkeletonFiller<T> sf;
    InterruptModuleFilter<T> imf;
    double  t1 = 0;
    double t2 = 0;
    double t3 = 0;
    double t4 = 0;
    size_t old = 0;
    size_t filter = 0;
public:
    ~ScheduleMaker(){
        std::cout<<"t1:"<<t1<<"s"<<std::endl;
        std::cout<<"t2:"<<t2<<"s"<<std::endl;
        std::cout<<"t3:"<<t3<<"s"<<std::endl;
        std::cout<<"t4:"<<t4<<"s"<<std::endl;
        std::cout<<"old:"<<old<<std::endl;
        std::cout<<"filter:"<<filter<<std::endl;
    }
    ScheduleMaker() =default;
    bool get_schedules(const std::vector<event_it>& prefix,int p,const std::vector<event_it>&es,std::vector<Schedule> &dest,bool is_interrupt = false);
};
template <class T>
bool ScheduleMaker<T>::get_schedules(const std::vector<event_it>& prefix,
                                     int p,
                                     const std::vector<event_it>&es,
                                     std::vector<Schedule> &dest,
                                     bool is_interrupt
                                     ){
    //先计算前缀所占时间片
    int prev_p = p;
    std::vector<T> ske_prefix;
    {
        //获取前缀的tid序列
        if(!prefix.empty()){
            T last_tid = prefix.front()->tid;
            ske_prefix.emplace_back(last_tid);
            prev_p--;
            for (int i = 1;i<prefix.size();i++) {
                if(prefix[i]->tid!=last_tid){
                    ske_prefix.emplace_back(prefix[i]->tid);
                    last_tid = prefix[i]->tid;
                    prev_p--;
                }
            }
        }
    }
    if (prev_p<=0){
        return true;
    }
    std::map<int, std::vector<event_it>> fun_insts;
    std::map<int,int>pri_mapping;
    {
        for(auto i = prefix.size();i<es.size();i++){
            fun_insts[es[i]->tid].emplace_back(es[i]);
            pri_mapping[es[i]->tid] =es[i]->pri;
        }
    }
    std::vector<std::vector<T>> skes;
    //接着先构建骨架
    auto s1 = std::chrono::steady_clock::now();
    sk.skeleton_construction(prev_p,fun_insts,skes);
    auto s2 = std::chrono::steady_clock::now();
    if (is_interrupt) {
        debugger2<<"enable interrupt filter!!!"<<std::endl;
        auto s3 = std::chrono::steady_clock::now();
        imf.filter(ske_prefix, skes, pri_mapping);
        auto s4 = std::chrono::steady_clock::now();
        t2 +=(std::chrono::duration<double>(s4-s3)).count();
    }
    if (skes.empty()){
        return false;
    }
    debugger2<<"start to fill ske!!!"<<std::endl;
    auto s5 = std::chrono::steady_clock::now();
    for (auto& ske:skes) {
        debugger2<<"fill";
//        prints(ske);
        int old = dest.size();
        sf.fill(prefix,ske,fun_insts,dest);
        debugger2<<"make "<<dest.size()-old<<" schedules"<<std::endl;
    }
    auto s6 = std::chrono::steady_clock::now();
    for (auto& ske:dest) {
        debugger2<<"[";
        for (auto& s:ske.exp_sch) {
            debugger2<<s<<",";
        }
        debugger2<<"]"<<std::endl;
    }
    auto s7 = std::chrono::steady_clock::now();
    old += dest.size();
    auto o = dest.size();
    filter+=(o-dest.size());
    auto s8 = std::chrono::steady_clock::now();
    t1 +=(std::chrono::duration<double>(s2-s1)).count();

    t3 +=(std::chrono::duration<double>(s6-s5)).count();
    t4 +=(std::chrono::duration<double>(s8-s7)).count();
//    std::cout<<"make "<<dest.size()<<" schedule"<<std::endl;
    return true;
}


#endif //DD4AVCPP_SCHEDULEMAKER_H
