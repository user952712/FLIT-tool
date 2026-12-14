//
// Created by user on 2025/6/27.
//

#ifndef DD4AVCPP_REDUNDANTSCHEDULEGENERATATIONFILTER_H
#define DD4AVCPP_REDUNDANTSCHEDULEGENERATATIONFILTER_H
#include "PrefixTree.h"
#include "algorithm"
#include "RedundantScheduleFilter.h"
#include "util.h"

class RedundantScheduleGeneratationFilter {
    RedundantScheduleFilter rsf;
    long long generated_reduction = 0;
    long long executed_reduction = 0;
public:
    virtual ~RedundantScheduleGeneratationFilter();

    bool check_if_generated(const std::vector<event_it>& act, const Store_Input_t& input);
    bool check_if_executed(const std::vector<event_it>& act, const Store_Input_t& input);
    bool check_path(const std::map<int,bool>& path);
};




#endif //DD4AVCPP_REDUNDANTSCHEDULEGENERATATIONFILTER_H
