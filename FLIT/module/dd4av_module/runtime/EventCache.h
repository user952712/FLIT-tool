//
// Created by user on 2025/8/17.
//

#ifndef DD4AV_EMBED_EVENTCACHE_H
#define DD4AV_EMBED_EVENTCACHE_H

#include "SharedType.h"
#include <list>

class EventCache {
    std::map<int,event_t> cache;
public:
    event_it get_cache(int key,int line,int tid,int type,uint64_t address,int pri);
    event_it get_cache(int key);
};
extern EventCache ec;

#endif //DD4AV_EMBED_EVENTCACHE_H
