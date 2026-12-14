//
// Created by user on 2025/6/23.
//

#ifndef DD4AVCPP_REDUNDANTSCHEDULEFILTER_H
#define DD4AVCPP_REDUNDANTSCHEDULEFILTER_H
#include "vector"
#include "PrefixTree.h"
#include "SharedType.h"
class RedundantScheduleFilter {
private:
    struct execute_mes{
        bool execute;
    };
    using test_boundle_key_t = std::array<int,4>;
    std::map<test_boundle_key_t,execute_mes> cache;
    // 检查a是否是b的顺序子序列
public:
    bool check_and_save(const std::vector<event_it>& act,const Store_Input_t& input);

    bool check_if_execute(const std::vector<event_it> &act, const Store_Input_t &input);

    bool check_path(const std::map<int, bool> &path);
};



#endif //DD4AVCPP_REDUNDANTSCHEDULEFILTER_H
