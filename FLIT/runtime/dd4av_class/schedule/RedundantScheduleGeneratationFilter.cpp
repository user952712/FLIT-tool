//
// Created by user on 2025/6/27.
//

#include "RedundantScheduleGeneratationFilter.h"

bool
RedundantScheduleGeneratationFilter::check_if_generated(const std::vector<event_it> &act, const Store_Input_t &input)  {
    bool res = rsf.check_and_save(act,input);
    if(res){
        generated_reduction++;
    }
    return res;
}

bool
RedundantScheduleGeneratationFilter::check_if_executed(const std::vector<event_it> &act, const Store_Input_t &input)  {
    bool res = rsf.check_if_execute(act,input);
    if(res){
        executed_reduction++;
    }
    return res;
}

bool RedundantScheduleGeneratationFilter::check_path(const std::map<int, bool> &path) {
    return rsf.check_path(path);
}

RedundantScheduleGeneratationFilter::~RedundantScheduleGeneratationFilter() {
    std::cout<<"generated_reduction:"<<generated_reduction<<std::endl;
    std::cout<<"executed_reduction:"<<executed_reduction<<std::endl;
}
