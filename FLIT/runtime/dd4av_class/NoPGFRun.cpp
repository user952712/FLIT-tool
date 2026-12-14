//
// Created by user on 2025/6/16.
//
#include <queue>
#include <unistd.h>
#include <unordered_map>
#include <fstream>
#include "NoPGFRun.h"
#include "iostream"
#include "../ExportFunction.h"
#include "analysis/AnalysisAtomicViolation.h"
#include "analysis/AnalysisAssertBug.h"
void NoPGFRun::init(){
    open_prefix_input_ignore = op.has_option("prefix_input_ignore");
    time_limit = op.get_long_double_option("timeout");
    se.init_symbolic_module_env(source.getRootDir());
}
void NoPGFRun::add_task(const TestBundle& tb,std::queue<TestBundle>& tasks){
    debugger<<"*******add task********"<<std::endl;
    prints(tb.sch.exp_sch);
    debugger<<"with:";
    prints_input(tb.input);
    tasks.emplace(tb);
}
void NoPGFRun::execute() {
    init();
    std::queue<TestBundle> tasks;
    //第一次不应该保留前缀
    add_task({Schedule{},Store_Input_t{},false},tasks);
    while (!tasks.empty()){
        lm.time_begin<lg::all_time,false>();
        std::cout<<"tasks size:"<<tasks.size()<<std::endl;
        auto task = tasks.front();
        tasks.pop();
        debugger<<"----------------testing:--------------------"<<std::endl;
        debugger<<" sch:";
        prints(task.sch.exp_sch);
        debugger<<" with input:";
        prints_input(task.input);
        debugger<<" with find_skip:";
        prints(task.sch.exp_skip);
        iterator_execute(task,tasks);
        lm.time_end<lg::all_time>();
        // if(tasks.size()>=fc.MAX_QUEUE_SIZE){
        //     //10W调度以上 就进行序列化到本地文件
        //     std::cout<<"serialize to temp"<<std::endl;
        //     serialize(tasks);
        // }
        // if(tasks.empty()){
        //     std::cout<<"deserialize from temp"<<std::endl;
        //     auto res = fc.deserialize(tasks,__get_cache_event__);
        //     if (!res){
        //         std::cout<<"no temp deserialize"<<std::endl;
        //         break;
        //     }
        // }
        if(time_limit<=lm.get_time<lg::all_time>()){
            break;
        }
    }
    output_analysis_mes();
    _sym_finally_do();
    lm.time_end<lg::all_time>();
    lm.log(std::cout);
    debugger<<"inner execute time:"<<execute_time<<"s"<<std::endl;
}
void NoPGFRun::get_init_schedule(const RunMes& rm,Schedule& dest){
//    assert(!rm.act_sch.empty());
    if (rm.act_sch.empty()){
        return;
    }
    dest.exp_sch.emplace_back(rm.act_sch[0]);
    for (int i = 1; i < rm.act_sch.size(); ++i) {
        if (rm.act_sch[i]->tid!=rm.act_sch[i-1]->tid){
            dest.exp_sch.emplace_back(rm.act_sch[i]);
        }
    }
}
bool NoPGFRun::check_new_path_and_get_prefix(const std::vector<event_it>& act_sch,const std::vector<event_it>& exp_sch,bool preserve_prefix,std::vector<event_it>& dest){
    //双指针
    size_t i1 = 0;
    size_t i2 = 0;
    while (i1<exp_sch.size()&&i2<act_sch.size()){
        if(exp_sch[i1]->key==act_sch[i2]->key){
            i2++;
        }
        i1++;
    }
    if(i2==act_sch.size()){
        return false;
    }
    //新路径
    if(!preserve_prefix){
        return true;
    }
    for (int i = 0; i < i2; ++i) {
        dest.emplace_back(act_sch[i]);
    }
    return true;
}
void NoPGFRun::get_key_point(const std::vector<event_it>& sch,std::vector<event_it>& dest_noskip){
    lm.time_begin<lg::get_key_point,false>();
    struct info{
        int last_thread = -1;
        bool has_write = false;
        bool has_other_thread= false;
    };
    std::unordered_map<size_t,info> key_threads;
    for(auto& e:sch){
        auto& in = key_threads[e->address];
        if(e->type==event_t::W){
            in.has_write = true;
        }
        if(in.last_thread==-1||in.last_thread==e->tid){
            in.last_thread = e->tid;
        }else{
            in.has_other_thread = true;
        }
    }
    for(auto& e:sch){
        auto& in = key_threads[e->address];
        if(in.has_other_thread&&in.has_write){
            dest_noskip.emplace_back(e);
        }
    }
    lm.time_end<lg::get_key_point>();
}
void NoPGFRun::get_key_point(const std::vector<event_it>& sch,int last_diff_point,std::vector<event_it>& dest_noskip){
    std::vector<event_it> right_sch;
    for(auto& e:sch){
        right_sch.emplace_back(e);
        if (e->key==last_diff_point){
            break;
        }
    }
    lm.time_begin<lg::get_key_point,false>();
    struct info{
        int last_thread = -1;
        bool has_write = false;
        bool has_other_thread= false;
    };
    std::unordered_map<size_t,info> key_threads;//int为上一个线程，bool是是否有W
    for(auto& e:right_sch){
        auto& in = key_threads[e->address];
        if(e->type==event_t::W){
            in.has_write = true;
        }
        if(in.last_thread==-1||in.last_thread==e->tid){
            in.last_thread = e->tid;
        }else{
            in.has_other_thread = true;
        }
    }
    for(auto& e:right_sch){
        auto& in = key_threads[e->address];
        if(in.has_other_thread&&in.has_write){
            dest_noskip.emplace_back(e);
        }
    }
    lm.time_end<lg::get_key_point>();
}
void NoPGFRun::complement_schedule(const std::vector<event_it>& all,const std::vector<event_it>& key_points,std::vector<event_it>& dest){
    lm.time_begin<lg::complement_schedule,false>();
    std::map<int,std::queue<event_it>> thread_map;
    for(auto e:all){
        thread_map[e->tid].push(e);
    }
    for(auto ke:key_points){
        auto& q = thread_map[ke->tid];
        while(q.front()!=ke){
            dest.emplace_back(q.front());
            q.pop();
        }
        dest.emplace_back(q.front());
        q.pop();
    }
    for(auto& t:thread_map){
        auto &q = thread_map[t.first];
        while(!q.empty()){
            dest.emplace_back(q.front());
            q.pop();
        }
    }
    lm.time_end<lg::complement_schedule>();
}


auto NoPGFRun::check_act_skip(const std::map<int,bool>& exp_skip,const Skip_Mest& act_skip,std::set<int> weak_point)->CheckRes{
    for(auto& skip:exp_skip){
        auto it = act_skip.mapping.find(skip.first);
        if(it!=act_skip.mapping.end()&&it->second->decide!=skip.second){
            return {CheckRes::WRONG,skip.first};
        }else if(weak_point.find(skip.first)==weak_point.end()&&it==act_skip.mapping.end()){
            return {CheckRes::REDUNDANCE,-1};
        }
    }
    return {CheckRes::RIGHT,-1};
}
void NoPGFRun::get_new_skip_point(const std::map<int,bool>&exp_skip,const Skip_Mest& act_skip,std::vector<int>&dest){
    for(auto &as:act_skip.skip_list){
        if (as.is_symbolic){
            if (exp_skip.find(as.key)==exp_skip.end()){
                dest.emplace_back(as.key);
            }
        }
    }
}
void NoPGFRun::get_new_skip_point(const std::map<int,bool>&exp_skip,const Skip_Mest& act_skip,int diff_point,std::vector<int>&dest){
    for(auto &as:act_skip.skip_list){
        if (as.is_symbolic){
            if (exp_skip.find(as.key)==exp_skip.end()){
                dest.emplace_back(as.key);
            }
        }
        if (as.key==diff_point){
            break;
        }
    }
}
void NoPGFRun::get_exp_skip(int neg_point,const std::vector<int>& new_skip,const Skip_Mest& run_mes,const std::map<int,bool>& old_exp,std::map<int,bool>& dest){
    dest = old_exp;
    for (auto s:new_skip) {
        auto it = run_mes.mapping.find(s);
        assert(it!=run_mes.mapping.end()&&it->second->is_symbolic);
        auto res = it->second->decide;
        if (s==neg_point){
            dest.emplace(s,!res);
            break;
        }else{
            dest.emplace(s,res);
        }

    }
}
// void NoPGFRun::iterator_execute(TestBundle &tb, std::queue<TestBundle>& tasks){
//
//     // 检查是否已执行过（关键点+输入）
//     lm.time_begin<lg::check_and_save,false>();
//     bool already_executed = rf.check_if_executed(tb.sch.exp_sch, tb.input);
//     lm.time_end<lg::check_and_save>();
//     if (already_executed) {
//         debugger2 << "已执行过，跳过" << std::endl;
//         return;
//     }
//     // 第一次执行特殊处理
//     bool is_first_execution = tb.sch.exp_sch.empty() && tb.input.keys.empty();
//
//     RunMes rm;
//     execute_test_bundles(tb, rm);
//
//     // 第一次执行时生成初始调度
//     if (is_first_execution) {
//         get_init_schedule(rm, tb.sch);
//     }
//
//     // 提取关键点（基于实际执行结果）
//     std::vector<event_it> act_keys;
//     get_key_point(rm.act_sch, act_keys);
//
//     // debugger << "[DEBUG] act_keys大小: " << act_keys.size() << std::endl;
//     // debugger << "[DEBUG] rm.act_sch大小: " << rm.act_sch.size() << std::endl;
//
//     // 检测是否为新路径
//     std::vector<event_it> exp_keys;
//     get_key_point(tb.sch.exp_sch, exp_keys);
//
//     std::vector<event_it> prefix;
//     bool new_path = check_new_path_and_get_prefix(act_keys, exp_keys, false, prefix);
//
//     // 获取新的skip points
//     std::vector<int> new_skip_points;
//     get_new_skip_point(tb.sch.exp_skip, rm.act_skip, new_skip_points);
//     debugger2 << "找到 " << new_skip_points.size() << " 个新skip points" << std::endl;
//
//     if (new_path) {
//         // 检查是否已执行过（关键点+输入）
//         lm.time_begin<lg::check_and_save,false>();
//         bool already_executed = rf.check_if_executed(act_keys, rm.act_input);
//         lm.time_end<lg::check_and_save>();
//         if (already_executed) {
//             debugger2 << "已执行过，跳过" << std::endl;
//             return;
//         }
//         debugger2 << "new path" << std::endl;
//
//         // 生成新调度
//         std::vector<Schedule> new_schedules;
//         schedule_generation(prefix, period_limit, act_keys, new_schedules);
//
//         for (auto& schedule : new_schedules) {
//             std::vector<event_it> all_sch;
//             complement_schedule(rm.act_sch, schedule.exp_sch, all_sch);
//
//             // 检查是否已生成过
//             lm.time_begin<lg::check_and_save,false>();
//             bool already_generated = rf.check_if_generated(schedule.exp_sch, rm.act_input);
//             lm.time_end<lg::check_and_save>();
//
//             if (already_generated) {
//                 debugger2 << "skip schedule" << std::endl;
//                 continue;
//             }
//
//             //lm.count<lg::schedule_sum>(1);
//
//             // 新调度 + 旧输入
//             TestBundle new_tb = {Schedule{std::move(all_sch)}, rm.act_input, true};
//
//             // 合并旧的skip规则和新的skip points - 保持原决策
//             new_tb.sch.exp_skip = tb.sch.exp_skip;
//             for (int skip_point : new_skip_points) {
//                 auto it = rm.act_skip.mapping.find(skip_point);
//                 if (it != rm.act_skip.mapping.end() && it->second->is_symbolic) {
//                     new_tb.sch.exp_skip.emplace(skip_point, it->second->decide);
//                 }
//             }
//             add_task(new_tb, tasks);
//         }
//         debugger2 << "新路径：通过符号执行生成新输入" << std::endl;
//
//         std::vector<std::pair<int, InputStruct>> new_inputs;
//         lm.time_begin<lg::solve_time,false>();
//         se.solve_and_get_input(new_skip_points, new_inputs);
//         lm.time_end<lg::solve_time>();
//
//         debugger2 << " 符号执行生成了 " << new_inputs.size() << " 个新输入" << std::endl;
//         for (auto& p : new_inputs) {
//             debugger2 << "  输入关联的skip-point: " << p.first << std::endl;
//         }
//
//         for (auto& p : new_inputs) {
//             auto si = (Store_Input_t)p.second;
//
//             // 检查是否已生成过
//             lm.time_begin<lg::check_and_save,false>();
//             bool already_generated = rf.check_if_generated(act_keys, si);
//             lm.time_end<lg::check_and_save>();
//
//             if (already_generated) {
//                 debugger2 << "skip generated input" << std::endl;
//                 continue;
//             }
//             //lm.count<lg::input_sum>(1);
//
//             // 创建新任务：旧调度 + 新输入
//             TestBundle new_tb = {Schedule{rm.act_sch}, std::move(si), false};
//
//             get_exp_skip(p.first, new_skip_points, rm.act_skip, tb.sch.exp_skip, new_tb.sch.exp_skip);
//
//             add_task(new_tb, tasks);
//         }
//
//     } else {
//         debugger << " 非新路径：通过符号执行生成新输入" << std::endl;
//
//         std::vector<std::pair<int, InputStruct>> new_inputs;
//         lm.time_begin<lg::solve_time,false>();
//         se.solve_and_get_input(new_skip_points, new_inputs);
//         lm.time_end<lg::solve_time>();
//
//         debugger << "生成了 " << new_inputs.size() << " 个新输入" << std::endl;
//         for (auto& p : new_inputs) {
//             debugger << "  输入关联的skip-point: " << p.first << std::endl;
//         }
//
//         for (auto& p : new_inputs) {
//             auto si = (Store_Input_t)p.second;
//
//             // 检查是否已生成过
//             lm.time_begin<lg::check_and_save,false>();
//             bool already_generated = rf.check_if_generated(act_keys, si);
//             lm.time_end<lg::check_and_save>();
//
//             if (already_generated) {
//                 debugger << "skip generated input" << std::endl;
//                 continue;
//             }
//
//             //lm.count<lg::input_sum>(1);
//             // 创建新任务：旧调度 + 新输入
//             TestBundle new_tb = {Schedule{rm.act_sch}, std::move(si), false};
//
//             get_exp_skip(p.first, new_skip_points, rm.act_skip, tb.sch.exp_skip, new_tb.sch.exp_skip);
//
//             add_task(new_tb, tasks);
//         }
//     }
//
// }
void NoPGFRun::iterator_execute(TestBundle &tb,std::queue<TestBundle>& tasks) {
    std::cout<<"xinban NoPGFRun::iterator_execute()"<<std::endl;
    RunMes rm;
    execute_test_bundles(tb,rm);
    debugger<<"act:"<<std::endl;
    prints(rm.act_sch);
    auto check_res = check_act_skip(tb.sch.exp_skip,rm.act_skip,tb.sch.weak_point);
    auto check_state = check_res.state;
    if (check_state==CheckRes::REDUNDANCE){
        return;
    }
    if(!tb.sch.exp_sch.empty()&&check_state==CheckRes::WRONG){
        debugger<<"WRONG path"<<std::endl;
        //修正
        // 不同点前的新分支
        assert(check_res.diff_point!=-1);
        std::vector<int> new_skip_point;
        get_new_skip_point(tb.sch.exp_skip,rm.act_skip,check_res.diff_point,new_skip_point);
        std::vector<std::pair<int,InputStruct>> dest;
        se.solve_and_get_input(new_skip_point,dest);
        for (auto &p:dest) {
            add_task(TestBundle{Schedule{rm.act_sch},(Store_Input_t)p.second,false},tasks);
//            tasks.back().inherit_prefix = prefix;
            //不应该使用  应该为空
            get_exp_skip(p.first,new_skip_point,rm.act_skip,tb.sch.exp_skip,tasks.back().sch.exp_skip);
        }
        std::vector<event_it> exp_key;
        std::vector<event_it> act_key;
        std::vector<event_it> prefix;
        get_key_point(rm.act_sch,rm.last_diff_key_point,act_key);
        get_key_point(tb.sch.exp_sch,exp_key);
        //不同点前面的关键点可以变动
        if(check_new_path_and_get_prefix(act_key,exp_key,true,prefix)){
            prefix.empty();
            std::vector<Schedule> dest;
            schedule_generation(prefix,period_limit,act_key,dest);
            std::map<int,bool> exp_skip = tb.sch.exp_skip;
            for (auto i:new_skip_point) {
                auto it = rm.act_skip.mapping.find(i);
                assert(it!=rm.act_skip.mapping.end()&&it->second->is_symbolic);
                exp_skip.emplace(i,it->second->decide);
            }
            for(auto&sch:dest){
                if(sch.exp_sch==act_key){
                    continue;
                }
                std::vector<event_it> all_sch;
                complement_schedule(rm.act_sch,sch.exp_sch,all_sch);
                add_task(TestBundle{sch,rm.act_input,false},tasks);
                tasks.back().sch.exp_skip = exp_skip;
                tasks.back().sch.weak_point.insert(new_skip_point.begin(),new_skip_point.end());
            }
            key_region.clear();
            key_prefix.clear();
        }
    }else{
        debugger<<"Right path"<<std::endl;
        analysis_execute_res(rm);
        std::vector<event_it> exp_key;
        std::vector<event_it> act_key;
        std::vector<event_it> prefix;
        get_key_point(rm.act_sch,act_key);
        get_key_point(tb.sch.exp_sch,exp_key);
        std::vector<int> new_skip_point;
        get_new_skip_point(tb.sch.exp_skip,rm.act_skip,new_skip_point);
        if(check_new_path_and_get_prefix(act_key,exp_key,false,prefix)){
            if(tb.has_inherit_prefix){
                prefix = tb.inherit_prefix;
                debugger<<"inherit_prefix:"<<std::endl;
                prints(tb.inherit_prefix);
            }
            prefix.empty();
            std::vector<Schedule> dest;
            schedule_generation(prefix,period_limit,act_key,dest);
            std::map<int,bool> exp_skip = tb.sch.exp_skip;
            for (auto i:new_skip_point) {
                auto it = rm.act_skip.mapping.find(i);
                assert(it!=rm.act_skip.mapping.end());
                assert(it->second->is_symbolic);
                exp_skip.emplace(i,it->second->decide);
            }
            for(auto&sch:dest){
                if(sch.exp_sch==act_key||rf.check_if_generated(sch.exp_sch,rm.act_input)){
                    continue;
                }
                debugger<<"key sch:"<<std::endl;
                prints(sch.exp_sch);
                std::vector<event_it> all_sch;
                complement_schedule(rm.act_sch,sch.exp_sch,all_sch);
                add_task(TestBundle{{all_sch,exp_skip},rm.act_input,false},tasks);
                tasks.back().sch.weak_point.insert(new_skip_point.begin(),new_skip_point.end());
            }
        }
        key_region.clear();
        key_prefix.clear();
        std::vector<std::pair<int,InputStruct>> dest;
        se.solve_and_get_input(new_skip_point,dest);
        for (auto &p:dest) {
            if(rf.check_if_generated(act_key,(Store_Input_t)p.second)){
                continue;
            }
            add_task(TestBundle{Schedule{rm.act_sch},(Store_Input_t)p.second,false},tasks);
            tasks.back().inherit_prefix = prefix;
            tasks.back().has_inherit_prefix = true;
            get_exp_skip(p.first,new_skip_point,rm.act_skip,tb.sch.exp_skip,tasks.back().sch.exp_skip);
        }
    }
}

void NoPGFRun::execute_test_bundles(const TestBundle &tb,RunMes &rm) {
    lm.count<lg::execute_sum>();
    auto res = tb.input.to_map();
    lm.time_begin<lg::all_execute_time,false>();
    debugger2<<"__reset_gv"<<std::endl;
    __set_input__(res);
    __reset_global_var__();
    debugger2<<"__custom_init__"<<std::endl;
    __custom_init__();
    __execute_schedule__(tb.sch,rm);
    lm.time_end<lg::all_execute_time>();
    execute_time +=rm.execute_time;
    thread_num = std::max(rm.thread_num,thread_num);
    analysis_execute_res(rm);
}
void NoPGFRun::analysis_execute_res(const RunMes& rm){
    DEBUG("analysis_execute_res");
    lm.time_begin<lg::all_analysis_time,false>();
    for (auto& ab:abs) {
        ab->analysis(rm);
    }
    lm.time_end<lg::all_analysis_time>();
}


bool NoPGFRun::p_schedule_generation(const std::vector<event_it> &prefix, int p,const std::vector<event_it>& es, std::vector<Schedule>& dest){

    bool has_bigger = sm.get_schedules(prefix,p,es,dest,is_interrupt);
    return has_bigger;
}
void NoPGFRun::schedule_generation(const std::vector<event_it> &prefix,int limit,
                                   const std::vector<event_it> & act_sch
        ,std::vector<Schedule>& dest) {
    lm.time_begin<lg::all_schedule_make_time,false>();
    debugger<<"prefix:{";
    for (auto& i:prefix) {
        debugger<<i->line<<",";
    }
    debugger<<"}"<<std::endl;
    //从p到limit
    std::set<int> threads;
    for(auto& e:act_sch){
        threads.emplace(e->tid);
    }
    size_t p = threads.size();
    limit = std::min(2*(int)threads.size()-1,limit);
    limit++;
    while(p<=limit){
        debugger2<<"generate "<<p<<" size period schedule"<<std::endl;
        p_schedule_generation(prefix,p,act_sch,dest);
        p++;
    }
    lm.count<lg::schedule_sum>(dest.size());
    lm.time_end<lg::all_schedule_make_time>();
}

void NoPGFRun::output_analysis_mes() {
    for (auto& ab:abs) {
        ab->output(std::cout);
    }
}

NoPGFRun::NoPGFRun(OptionParser &op):op(op),period_limit(op.get_int_option("bug_depth")),se(lm){
    char buffer[PATH_MAX];
    // 读取当前进程的可执行文件符号链接
    ssize_t len = readlink("/proc/self/exe", buffer, sizeof(buffer) - 1);
    buffer[len] = 0;
    source.set_target_path(buffer);
    if (op.has_option("atomic_violation")){
        abs.emplace_back(std::make_shared<AnalysisAtomicViolation>());
    }else{
        abs.emplace_back(std::make_shared<AnalysisAssertBug>());
    }
}

// void NoPGFRun::serialize(std::queue<TestBundle> &tasks) {
//     fc.serialize(tasks);
// }
// void  NoPGFRun::deserialize(std::queue<TestBundle> &tasks){
//     auto res = fc.deserialize(tasks,__get_cache_event__);
// }








