//
// Created by user on 2025/7/9.
//

#ifndef DD4AVPASS_TYPE_H
#define DD4AVPASS_TYPE_H
#include <utility>

#include "SharedType.h"
struct TestBundle{
    Schedule sch;
    std::vector<event_it> inherit_prefix;
    Store_Input_t input;
    bool preserve_prefix = true;
    bool has_inherit_prefix = false;
    TestBundle(Schedule sch, Store_Input_t input, bool preservePrefix) : sch(std::move(sch)), input(std::move(input)),
                                                                                     preserve_prefix(preservePrefix){
    }
    void serialize(std::ofstream& outFile) const;
    TestBundle() = default;
    void deserialize(std::ifstream &inFile, const std::function<event_it(int)> &fun);
};


struct PointMes{
    enum Type{
        R,W
    } type;
    std::string address;
    std::string fun;
};
#endif //DD4AVPASS_TYPE_H
