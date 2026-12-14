//
// Created by user on 2025/9/18.
//
#include "Type.h"
#include "fstream"

// void TestBundle::serialize(std::ofstream &outFile) const{
//     // 序列化 Schedule
//     sch.serialize(outFile);
//
//     // 序列化 has_inherit_prefix
//     outFile.write(reinterpret_cast<const char*>(&has_inherit_prefix), sizeof(has_inherit_prefix));
//
//     // 序列化 inherit_prefix (存储 key 而不是指针)
//     size_t inheritPrefixSize = inherit_prefix.size();
//     outFile.write(reinterpret_cast<const char*>(&inheritPrefixSize), sizeof(inheritPrefixSize));
//     for (const auto& event : inherit_prefix) {
//         int key = event ? event->key : -1;
//         outFile.write(reinterpret_cast<const char*>(&key), sizeof(key));
//     }
//
//     // 序列化 Store_Input_t
//     input.serialize(outFile);
// }
// // 反序列化方法
// void TestBundle::deserialize(std::ifstream& inFile,const std::function<event_it (int)>& fun) {
//     // 反序列化 Schedule
//     sch.deserialize(inFile, fun);
//
//     // 反序列化 has_inherit_prefix
//     inFile.read(reinterpret_cast<char*>(&has_inherit_prefix), sizeof(has_inherit_prefix));
//
//     // 反序列化 inherit_prefix
//     size_t inheritPrefixSize;
//     inFile.read(reinterpret_cast<char*>(&inheritPrefixSize), sizeof(inheritPrefixSize));
//     inherit_prefix.resize(inheritPrefixSize);
//     for (size_t i = 0; i < inheritPrefixSize; ++i) {
//         int key;
//         inFile.read(reinterpret_cast<char*>(&key), sizeof(key));
//
//         // 从缓存中查找对应的 event_it
//         inherit_prefix[i] = fun(key);
//     }
//
//     // 反序列化 Store_Input_t
//     input.deserialize(inFile);
// }