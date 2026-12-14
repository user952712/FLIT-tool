//
// Created by user on 2025/6/17.
//

#ifndef DD4AVCPP_PREFIXTREE_H
#define DD4AVCPP_PREFIXTREE_H

#include <map>
#include <vector>
#include "SharedType.h"
class PrunedTrie {
private:
    class TrieNode {
    public:
        std::map<uint8_t,TrieNode> children{};
        std::set<Store_Input_t>* inputs{nullptr};
         ~TrieNode() {
            delete inputs;
        }
    };
public:

private:
    TrieNode root;
public:
    PrunedTrie()= default;
//    // 更新前缀树并检查当前序列是否是之前序列的前缀
//    bool updateAndSearch(const std::vector<event_t>& seq) {
//        bool res = true;
//        auto* tar = &root;
//        for (int i = 0; i < seq.size(); ++i) {
//            auto& e = seq[i];
//            auto it  = tar->children.find(e.key);
//            if (it==tar->children.end()){
//                res = false;
//                it = tar->children.emplace(e.key,TrieNode{}).first;
//            }
//            tar = &it->second;
//        }
//        return res;
//    }
    bool updateAndSearch(const std::vector<event_it>& seq,const Store_Input_t &input) {
        bool res = true;
        auto* tar = &root;
        for (auto e : seq) {
            auto it  = tar->children.find(e->tid);
            if (it==tar->children.end()){
                res = false;
                it = tar->children.emplace(e->tid,TrieNode{}).first;
            }
            tar = &it->second;
        }
        if(!tar->inputs){
            tar -> inputs = new std::set<Store_Input_t>{};
            tar->inputs->emplace(input);
            res = false;
        }else{
            if(tar->inputs->find(input)==tar->inputs->end()){
                tar->inputs->emplace(input);
                res = false;
            }
        }
        return res;
    }
//    bool updateAndSearch(const std::vector<int>& seq_key) {
//        bool res = true;
//        auto* tar = &root;
//        for (int i = 0; i < seq_key.size(); ++i) {
//            auto& e = seq_key[i];
//            auto it  = tar->children.find(e);
//            if (it==tar->children.end()){
//                res = false;
//                it = tar->children.emplace(e,TrieNode{}).first;
//            }
//            tar = &it->second;
//        }
//        return res;
//    }
    bool check(const std::vector<event_it>& seq){
        auto* tar = &root;
        for (int i = 0; i < seq.size(); ++i) {
            auto& e = seq[i];
            auto it  = tar->children.find(e->tid);
            if (it==tar->children.end()){
               return false;
            }
            tar = &it->second;
        }
        return true;
    }
    bool check(const std::vector<int>& seq_key){
        auto* tar = &root;
        for (int i = 0; i < seq_key.size(); ++i) {
            auto& e = seq_key[i];
            auto it  = tar->children.find(e);
            if (it==tar->children.end()){
                return false;
            }
            tar = &it->second;
        }
        return true;
    }
};
template <class T>
class AntiPrunedTrie {
private:
    class TrieNode {
    public:
        std::map<T, TrieNode> children;
        bool isEnd = false;   // 标记是否是一个序列的结束（即某个序列在此节点结束）
        std::vector<u_int8_t> v;
        // 注意：我们可能还需要记录这个序列是否是一个完整序列的结束，同时为了处理情况2（当前序列是某个之前序列的前缀），我们还需要标记该节点是否是一个序列的结束。
    };
    TrieNode root{};
public:
    AntiPrunedTrie()= default;
    // 更新前缀树并检查当前序列是否是之前序列的前缀
    bool updateAndSearch(const std::vector<T>& seq,const std::vector<u_int8_t>& v) {
        bool res = false;
        auto* tar = &root;
        for (int i = 0; i < seq.size(); ++i) {
            auto& e = seq[i];
            res = res || (tar->isEnd&&tar->v==v);
            auto it  = tar->children.find(e);
            if (it==tar->children.end()){
                it = tar->children.emplace(e,TrieNode{}).first;
            }
            tar = &it->second;
        }
        if (tar->isEnd){
            //相等也算
            return  res||tar->v==v;
        }else{
            //新增
            tar->isEnd = true;
            tar->v = v;
            return res;
        }
    }
};



#endif //DD4AVCPP_PREFIXTREE_H
