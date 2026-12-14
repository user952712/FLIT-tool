//
// Created by user on 2025/6/23.
//

#include <algorithm>
#include "RedundantScheduleFilter.h"
#include "MurmurHash3.h"
#include "iterator"
bool RedundantScheduleFilter::check_and_save(const std::vector<event_it> &act,const Store_Input_t& input) {
    //act,input
    std::vector<uint8_t> temps;
    std::transform(act.begin(),act.end(),std::back_inserter(temps),[](const event_it& it)->uint8_t{
        return it->tid;
    });
    auto mp = input.to_map();
    size_t total_size = temps.size() + mp.size() * (sizeof(int) + 1);
    temps.reserve(total_size);

    for(auto& [k, v] : mp) {
        // 按字节写入int，避免字节序和别名问题
        for (size_t i = 0; i < sizeof(int); ++i) {
            temps.push_back(static_cast<uint8_t>(k >> (i * 8)));
        }
        temps.push_back(v);
    }
    test_boundle_key_t key;
    MurmurHash3_x64_128(temps.data(),temps.size(),0,key.data());
    auto it = cache.find(key);
    if(it == cache.end()){
        cache.emplace(key,execute_mes{false});
        return false;
    }
    return true;
}
bool RedundantScheduleFilter::check_if_execute(const std::vector<event_it>& act, const Store_Input_t& input) {
    //act,input
    std::vector<uint8_t> temps;
    std::transform(act.begin(),act.end(),std::back_inserter(temps),[](const event_it& it)->uint8_t{
        return it->tid;
    });
    auto mp = input.to_map();
    size_t total_size = temps.size() + mp.size() * (sizeof(int) + 1);
    temps.reserve(total_size);

    for(auto& [k, v] : mp) {
        // 按字节写入int，避免字节序和别名问题
        for (size_t i = 0; i < sizeof(int); ++i) {
            temps.push_back(static_cast<uint8_t>(k >> (i * 8)));
        }
        temps.push_back(v);
    }
    test_boundle_key_t key;
    MurmurHash3_x64_128(temps.data(),temps.size(),0,key.data());
    auto it = cache.find(key);
    if(it == cache.end()){
        cache.emplace(key,execute_mes{true});
        return false;
    }
    if(it->second.execute){
        return true;
    }
    it->second.execute = true;
    return false;
}

bool RedundantScheduleFilter::check_path(const std::map<int, bool> &path) {
    std::vector<uint8_t> temps;
    size_t total_size =  path.size() * (sizeof(int) + 1);

    return false;
}

