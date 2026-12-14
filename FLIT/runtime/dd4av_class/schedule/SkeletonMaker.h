//
// Created by user on 2025/6/18.
//

#ifndef DD4AVCPP_SKELETONMAKER_H
#define DD4AVCPP_SKELETONMAKER_H

#include <map>
#include <string>
#include <vector>
#include <set>
#include "SharedType.h"

template <typename T>
class SkeletonMaker {
    const static T no_number;
    T get_non_empty_thread(const std::vector<T>& path,const std::map<T, size_t> & fun_size,const std::set<T> &decide);
    bool check_skeleton_legal(const std::vector<T>& path,const std::map<T, size_t>& fun_size);
    bool back_trace(std::vector<T>& path,std::vector<std::set<T>>& decides,std::map<T, size_t> & fun_size);
public:
    void skeleton_construction(int p,const std::map<T,std::vector<event_it>>& fun_insts
            ,std::vector<std::vector<T>>& dest);
};
template <typename T>
const T SkeletonMaker<T>::no_number = (T)(-1);
template<typename T>
bool SkeletonMaker<T>::back_trace(std::vector<T> &path, std::vector<std::set<T>> &decides,
                                  std::map<T, size_t> &fun_size)  {
    do{
        //继续回溯
        if (path.back()!=no_number){
            fun_size[path.back()]++;
        }
        path.erase(path.end()-1);
        decides.erase(decides.end()-1);
        if (path.empty()){
            return false;
        }
    }
    while (get_non_empty_thread(path,fun_size,decides.back())==no_number);
    if (path.back()!=no_number){
        fun_size[path.back()]++;
        path.back() = no_number;
    }
    //最后检查一次是否成功
    return true;
}

template<typename T>
bool SkeletonMaker<T>::check_skeleton_legal(const std::vector<T> &path,
                                            const std::map<T, size_t> &fun_size){
    std::set<T> no_empty_fun;
    for (auto&[k,v]:fun_size) {
        if (v) no_empty_fun.emplace(k);
    }
    for (auto&s: path) {
        auto it = no_empty_fun.find(s);
        if (it!=no_empty_fun.end()){
            no_empty_fun.erase(it);
        }
    }
    return no_empty_fun.empty();
}
template<typename T>
T SkeletonMaker<T>::get_non_empty_thread(const std::vector<T>& path,const std::map<T, size_t> &fun_size,
                                                   const std::set<T> &decide) {
    for(auto& [k,v]:fun_size){
        if (v&&decide.find(k)==decide.end()) {
            return k;
        }
    }
    return no_number;
}
template<typename T>
void SkeletonMaker<T>::skeleton_construction(int p, const std::map<T, std::vector<event_it>> &fun_insts,
                                             std::vector<std::vector<T>> &dest){
    debugger2<<"skeleton_construction"<<std::endl;
    //本质是回溯算法
    std::vector<T> curr_path;
    std::vector<std::set<T>> decides;
    std::map<T, size_t> fun_size;
    for (auto&[name,es]:fun_insts) {
        fun_size[name] = es.size();
    }
    std::map<T, size_t> copy_fun_size = fun_size;
    curr_path.emplace_back(no_number);
    decides.emplace_back();
    while (true){
        if (curr_path.size()==p+1){
            //叶节点  保存并回溯
            //先检查一下非空线程是否都包含
            if(check_skeleton_legal(curr_path,copy_fun_size)){
                dest.emplace_back(curr_path);
                dest.back().erase(dest.back().end()-1);
            }
            if (!back_trace(curr_path,decides,fun_size)){
                break;//回溯失败结束
            }
        }
        //决策
        auto decide = get_non_empty_thread(curr_path,fun_size,decides.back());
        if (decide==no_number){
            if (!back_trace(curr_path,decides,fun_size)){
                break;
            }
        }else{
            //决策成功
            curr_path.back() = decide;
            decides.back().emplace(decide);
            --fun_size[decide];
            curr_path.emplace_back(no_number);//递进一层
            decides.emplace_back();
            decides.back().emplace(decide);//防止同线程相邻
            //
        }
    }
}


#endif //DD4AVCPP_SKELETONMAKER_H
