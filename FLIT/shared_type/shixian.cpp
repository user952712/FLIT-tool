//
// Created by user on 2025/7/17.
//
#include <algorithm>
#include "SharedType.h"
#include "fstream"
nouse no;
Store_Input_t::Store_Input_t(const std::map<int, uint8_t> &mapping) {
    keys.reserve(mapping.size());
    values.reserve(mapping.size());
    for (const auto& [k, v] : mapping) {
        keys.push_back(k);
        values.push_back(v);
    }
    // 确保构造后 keys 排序
    sort_keys();
}

InputStruct Store_Input_t::to_map() const {
    if(!keys.empty()){
        std::map<int, uint8_t> res;
        for (size_t i = 0; i < keys.size(); ++i) {
            res.emplace(keys[i],values[i]);
        }
        return res;
    }
    return {};
}

bool Store_Input_t::operator<(const Store_Input_t &rhs) const {
    return std::tie(keys, values) < std::tie(rhs.keys, rhs.values);
}

bool Store_Input_t::operator>(const Store_Input_t &rhs) const {
    return rhs < *this;
}

bool Store_Input_t::operator<=(const Store_Input_t &rhs) const {
    return !(rhs < *this);
}

bool Store_Input_t::operator>=(const Store_Input_t &rhs) const {
    return !(*this < rhs);
}

void Store_Input_t::swap(Store_Input_t& other) noexcept {
    keys.swap(other.keys);
    values.swap(other.values);
}
void Store_Input_t::sort_keys()  {
    std::vector<size_t> indices(keys.size());
    for (size_t i = 0; i < indices.size(); ++i) indices[i] = i;
    std::sort(indices.begin(), indices.end(), [this](size_t a, size_t b) {
        return keys[a] < keys[b];
    });

    std::vector<int> sorted_keys;
    std::vector<uint8_t> sorted_values;
    sorted_keys.reserve(keys.size());
    sorted_values.reserve(values.size());

    for (auto idx : indices) {
        sorted_keys.push_back(keys[idx]);
        sorted_values.push_back(values[idx]);
    }

    keys = std::move(sorted_keys);
    values = std::move(sorted_values);
}

// void Store_Input_t::serialize(std::ofstream &outFile) const  {
//     // 序列化 keys
//     size_t keysSize = keys.size();
//     outFile.write(reinterpret_cast<const char*>(&keysSize), sizeof(keysSize));
//     for (const auto& key : keys) {
//         outFile.write(reinterpret_cast<const char*>(&key), sizeof(key));
//     }
//
//     // 序列化 values
//     size_t valuesSize = values.size();
//     outFile.write(reinterpret_cast<const char*>(&valuesSize), sizeof(valuesSize));
//     outFile.write(reinterpret_cast<const char*>(values.data()), valuesSize * sizeof(uint8_t));
// }

// void Store_Input_t::deserialize(std::ifstream &inFile) {
//     // 反序列化 keys
//     size_t keysSize;
//     inFile.read(reinterpret_cast<char*>(&keysSize), sizeof(keysSize));
//     keys.resize(keysSize);
//     for (size_t i = 0; i < keysSize; ++i) {
//         inFile.read(reinterpret_cast<char*>(&keys[i]), sizeof(int));
//     }
//
//     // 反序列化 values
//     size_t valuesSize;
//     inFile.read(reinterpret_cast<char*>(&valuesSize), sizeof(valuesSize));
//     values.resize(valuesSize);
//     inFile.read(reinterpret_cast<char*>(values.data()), valuesSize * sizeof(uint8_t));
// }
Store_Input_t::Store_Input_t() = default;


bool skip_point_decide::operator<(const skip_point_decide &rhs) const {
    return key < rhs.key;
}

skip_point_decide::skip_point_decide(int key, bool decide, bool isSymbolic) : key(key), decide(decide),
                                                                              is_symbolic(isSymbolic) {}

skip_point_decide::skip_point_decide() = default;

// void Schedule::serialize(std::ofstream &outFile) const{
//     // 序列化 exp_sch (存储 key 而不是指针)
//     size_t expSchSize = exp_sch.size();
//     outFile.write(reinterpret_cast<const char*>(&expSchSize), sizeof(expSchSize));
//     for (const auto& event : exp_sch) {
//         int key = event ? event->key : -1;
//         outFile.write(reinterpret_cast<const char*>(&key), sizeof(key));
//     }
//
//     // 序列化 exp_skip
//     size_t expSkipSize = exp_skip.size();
//     outFile.write(reinterpret_cast<const char*>(&expSkipSize), sizeof(expSkipSize));
//     for (const auto& pair : exp_skip) {
//         outFile.write(reinterpret_cast<const char*>(&pair.first), sizeof(pair.first));
//         outFile.write(reinterpret_cast<const char*>(&pair.second), sizeof(pair.second));
//     }
//
//     // 序列化 weak_point
//     size_t weakPointSize = weak_point.size();
//     outFile.write(reinterpret_cast<const char*>(&weakPointSize), sizeof(weakPointSize));
//     for (const auto& point : weak_point) {
//         outFile.write(reinterpret_cast<const char*>(&point), sizeof(point));
//     }
// }
//
// void Schedule::deserialize(std::ifstream& inFile,const std::function<event_it (int)>& fun) {
//     // 反序列化 exp_sch
//     size_t expSchSize;
//     inFile.read(reinterpret_cast<char*>(&expSchSize), sizeof(expSchSize));
//     exp_sch.resize(expSchSize);
//     for (size_t i = 0; i < expSchSize; ++i) {
//         int key;
//         inFile.read(reinterpret_cast<char*>(&key), sizeof(key));
//
//         // 从缓存中查找对应的 event_it
//         exp_sch[i] = fun(key);
//     }
//
//     // 反序列化 exp_skip
//     size_t expSkipSize;
//     inFile.read(reinterpret_cast<char*>(&expSkipSize), sizeof(expSkipSize));
//     for (size_t i = 0; i < expSkipSize; ++i) {
//         int key;
//         bool value;
//         inFile.read(reinterpret_cast<char*>(&key), sizeof(key));
//         inFile.read(reinterpret_cast<char*>(&value), sizeof(value));
//         exp_skip[key] = value;
//     }
//
//     // 反序列化 weak_point
//     size_t weakPointSize;
//     inFile.read(reinterpret_cast<char*>(&weakPointSize), sizeof(weakPointSize));
//     for (size_t i = 0; i < weakPointSize; ++i) {
//         int point;
//         inFile.read(reinterpret_cast<char*>(&point), sizeof(point));
//         weak_point.insert(point);
//     }
// }
