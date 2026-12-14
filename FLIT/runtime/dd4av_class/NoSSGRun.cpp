//
// Created by user on 2025/8/22.
//

#include "NoSSGRun.h"
//
// Created by user on 2025/6/16.
//
#include <queue>
#include <unistd.h>
#include "iostream"
#include "../ExportFunction.h"
#include "analysis/AnalysisAtomicViolation.h"
#include "analysis/AnalysisAssertBug.h"
void NoSSGRun::init(){
//    open_prefix_input_ignore = false;
    time_limit = op.get_long_double_option("timeout");
    se.init_symbolic_module_env(source.getRootDir());
    time_limit = 5;
}
void NoSSGRun::execute() {
    lm.time_begin<lg::all_time>();
    init();
    std::queue<TestBundle> tasks;
    debugger<<"time_limit:"<<time_limit<<std::endl;
    while(lm.get_time<lg::all_time>()< time_limit){
        if(tasks.empty()){
            tasks.emplace(Schedule{},Store_Input_t{},false);
        }
        std::cout<<"task size:"<<tasks.size()<<std::endl;
        auto tar = tasks.front();
        tasks.pop();
        RunMes rm;
        if(tar.sch.exp_sch.empty()){
            debugger<<"random execute"<<std::endl;
            lm.count<lg::schedule_sum>();
            execute_random(rm);
        }else{
            debugger<<"symbol execute"<<std::endl;
            execute_test_bundle(tar,rm);
        }
        // 获取新的skip points
        std::vector<int> new_skip_points;
        get_new_skip_point(tar.sch.exp_skip, rm.act_skip, new_skip_points);


        std::vector<std::pair<int, InputStruct>> new_inputs;
        lm.time_begin<lg::solve_time, false>();
        se.solve_and_get_input(new_skip_points,new_inputs);
        lm.time_end<lg::solve_time>();

        lm.count<lg::input_sum>(new_inputs.size());
        for(auto& in:new_inputs){
            auto si = (Store_Input_t)in.second;

            // 检查是否已生成过
            lm.time_begin<lg::check_and_save,false>();
            bool already_generated = rf.check_if_generated(rm.act_sch, si);
            lm.time_end<lg::check_and_save>();

            if (already_generated) {
                debugger2 << "skip generated input" << std::endl;
                continue;
            }
            TestBundle new_tb = {Schedule{rm.act_sch}, si,false};
            get_exp_skip(in.first, new_skip_points, rm.act_skip, tar.sch.exp_skip, new_tb.sch.exp_skip);
            tasks.emplace(new_tb);
        }
        lm.time_end<lg::all_time>();
        lm.time_begin<lg::all_time,false>();
    }
    lm.log(std::cout);
    output_analysis_mes();
    _sym_finally_do();
}
void NoSSGRun::execute_test_bundle(const TestBundle &tb,RunMes &rm){
    open_prefix_input_ignore =op.has_option("prefix_input_ignore");
    lm.count<lg::execute_sum>();
    auto res = tb.input.to_map();
    lm.time_begin<lg::all_execute_time,false>();
    __set_input__(res);
    debugger2<<"__reset_gv"<<std::endl;
    __reset_global_var__();
    debugger2<<"__custom_init__"<<std::endl;
    __custom_init__();
    __execute_schedule__(tb.sch,rm);
    lm.time_end<lg::all_execute_time>();
    thread_num = std::max(rm.thread_num,thread_num);
    analysis_execute_res(rm);
}
void NoSSGRun::execute_random(RunMes &rm) {
    open_prefix_input_ignore = false;
    lm.count<lg::execute_sum>();
    __set_input__({});
    debugger2<<"__reset_gv"<<std::endl;
    __reset_global_var__();
    debugger2<<"__custom_init__"<<std::endl;
    __custom_init__();
    lm.time_begin<lg::all_execute_time,false>();
//    __execute_schedule__(tb.sch,rm);
    __execute_schedule_random__(rm);
    lm.time_end<lg::all_execute_time>();
    thread_num = std::max(rm.thread_num,thread_num);
    analysis_execute_res(rm);
}
void NoSSGRun::analysis_execute_res(const RunMes& rm){
    DEBUG("analysis_execute_res");
    lm.time_begin<lg::all_analysis_time,false>();
    for (auto& ab:abs) {
        ab->analysis(rm);
    }
    lm.time_end<lg::all_analysis_time>();
}

void NoSSGRun::output_analysis_mes() {
    for (auto& ab:abs) {
        ab->output(std::cout);
    }
}

NoSSGRun::NoSSGRun(OptionParser &op):op(op),se(lm)
{
    char buffer[PATH_MAX];
    // 读取当前进程的可执行文件符号链接
    ssize_t len = readlink("/proc/self/exe", buffer, sizeof(buffer) - 1);
    buffer[len] = 0;
    source.set_target_path(buffer);
    if (op.has_option("atomic_violation"))
    {
        abs.emplace_back(std::make_shared<AnalysisAtomicViolation>());
    }
    else
    {
        abs.emplace_back(std::make_shared<AnalysisAssertBug>());
    }
    auto res = op.get_option("test_type");
}

void NoSSGRun::get_new_skip_point(const std::map<int,bool>&exp_skip,const Skip_Mest& act_skip,std::vector<int>&dest){
    for(auto &as:act_skip.skip_list){
        if (as.is_symbolic){
            if (exp_skip.find(as.key)==exp_skip.end()){
                dest.emplace_back(as.key);
            }
        }
    }
}

void NoSSGRun::get_exp_skip(int neg_point,const std::vector<int>& new_skip,const Skip_Mest& run_mes,const std::map<int,bool>& old_exp,std::map<int,bool>& dest){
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