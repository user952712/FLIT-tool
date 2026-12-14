//
// Created by user on 2025/8/17.
//

#include <cassert>
#include "EventCache.h"

event_it EventCache::get_cache(int key, int line, int tid, int type, uint64_t address, int pri){
    auto it = cache.find(key);
    if(it==cache.end()){
        it = cache.emplace(key,event_t{key,tid,pri,line,address,(event_t::Type_t)type}).first;
    }
    return &(it->second);
}

event_it EventCache::get_cache(int key) {
    auto it = cache.find(key);
    assert(it!=cache.end());
    return &(it->second);
}

EventCache ec;