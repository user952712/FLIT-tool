//
// Created by user on 2025/9/19.
//

#ifndef DD4AV_EMBED_DOMAINSERIALIZE_H
#define DD4AV_EMBED_DOMAINSERIALIZE_H
#include "Type.h"
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/set.hpp>
#include <boost/serialization/map.hpp>
extern std::function<event_it (int)> get_event_cache_fun;
namespace boost::serialization{
    // 使用 split_free 来为自由函数分离 save 和 load
    template<class Archive>
    void save(Archive & ar, const TestBundle & p, const unsigned int version) {
        // 序列化events: 存储每个event的key
        std::vector<int> eventKeys;
        eventKeys.reserve(p.sch.exp_sch.size());
        for (const auto& event :p.sch.exp_sch) {
            eventKeys.push_back(event->key); // 假设event_t有key成员
        }
        ar & eventKeys;
        ar & p.sch.exp_skip;
        ar & p.sch.weak_point;
        //ar & p.has_inherit_prefix;
        // 序列化events: 存储每个event的key
        eventKeys.clear();
        // for (const auto& event : p.inherit_prefix) {
        //     eventKeys.push_back(event->key); // 假设event_t有key成员
        // }
        ar & eventKeys;
        ar & p.input.keys;
        ar & p.input.values;
    }
    template<class Archive>
    void load(Archive & ar,TestBundle & p, const unsigned int version) {
        assert(get_event_cache_fun);
        // 序列化events: 存储每个event的key
        std::vector<int> eventKeys;
        ar & eventKeys;
        for (const auto& k :eventKeys) {
            p.sch.exp_sch.emplace_back(get_event_cache_fun(k));
        }
        ar & p.sch.exp_skip;
        ar & p.sch.weak_point;
        //ar & p.has_inherit_prefix;
        // 序列化events: 存储每个event的key
        eventKeys.clear();
        ar & eventKeys;
        // for (const auto& k :eventKeys) {
        //     p.inherit_prefix.emplace_back(get_event_cache_fun(k));
        // }
        ar & p.input.keys;
        ar & p.input.values;
    }
    template<class Archive>
    void serialize(Archive & ar, TestBundle & p, const unsigned int version) {
        boost::serialization::split_free(ar, p, version);
    }
}



#endif //DD4AV_EMBED_DOMAINSERIALIZE_H
