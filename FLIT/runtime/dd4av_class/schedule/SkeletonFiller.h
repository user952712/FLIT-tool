//
// Created by user on 2025/6/18.
//

#ifndef DD4AVCPP_SKELETONFILLER_H
#define DD4AVCPP_SKELETONFILLER_H

#include <vector>
#include <string>
#include <iostream>
#include "map"
#include "set"
#include "util.h"

template <class T>
class SkeletonFiller {
private:

    bool check_path(const std::map<T, size_t>& fun_size);
    void translate_path_to_real_schedule(const std::vector<event_it>& prefix,
                                         const std::vector<T> &ske,
                                         const std::map<T, std::vector<event_it>> &fun,
                                         const std::vector<int>& path,
                                         Schedule &dest);
public:
    void fill(const std::vector<event_it>& prefix,
              const std::vector<T> &ske,
              const std::map<T, std::vector<event_it>> &fun,
              std::vector<Schedule> &dest);
};

template<class T>
void SkeletonFiller<T>::translate_path_to_real_schedule(const std::vector<event_it>& prefix,
                                                        const std::vector<T> &ske,
                                                        const std::map<T,std::vector<event_it>> &fun,
                                                        const std::vector<int>& path,
                                                        Schedule &dest) {
    std::map<T,size_t> f_index;
    for (auto&[k,v]:fun) {
        f_index[k] = 0;
    }
    for (auto t:prefix) {
        dest.exp_sch.emplace_back(t);
    }
    for (auto i = 0;i<path.size();i++) {
        auto& f_name = ske[i];
        auto& f = fun.find(f_name)->second;
        auto& ind = f_index[f_name];
        for (int j = 0; j < path[i]; ++j) {
            dest.exp_sch.emplace_back(f[j + ind]);
        }
        ind += path[i];
    }
}

template<class T>
bool SkeletonFiller<T>::check_path(const std::map<T, size_t> &fun_size) {
    return !std::any_of(fun_size.begin(),fun_size.end(),[](const std::pair<T, size_t>& p)->bool {return p.second;});
}


template<class T>
void SkeletonFiller<T>::fill(const std::vector<event_it>& prefix,
                             const std::vector<T> &ske,
                             const std::map<T, std::vector<event_it>> &fun,
                             std::vector<Schedule> &dest)  {

    std::map<uint8_t,int> thread_last_period;
    for (int i = 0; i < ske.size(); ++i) {
        thread_last_period[ske[i]] = i;
    }
    std::map<T, size_t> fun_size;
    for (const auto&[k,v]:fun) {
        fun_size[k] = v.size();
    }
    //同样是回溯法
    std::vector<int> path;
    path.emplace_back(0);
    while (true){
//        prints(path);
        if (path.empty()){
            break;
        }
        if (path.size()==ske.size()+1){
            //叶节点  存入并回溯
//            if (check_path(fun_size)){
////                debugger<<"right res:";
////                prints(path);
//
//            }
           //移除无用点
            path.erase(path.end()-1);
            translate_path_to_real_schedule(prefix,ske,fun,path,dest.emplace_back());
//            debugger<<"no res:";
//            prints(path);
            auto &f_size = fun_size.find(ske[path.size()-1])->second;
            f_size += path.back();
            path.erase(path.end()-1);
            continue;
        }
        //决策
        auto& leave_size = fun_size.find(ske[path.size()-1])->second;;
        if(!leave_size){
            //不合理决策 需要回溯了
            leave_size += path.back();
            path.erase(path.end()-1);
            continue;
        }
        if(thread_last_period[ske[path.size()-1]]==path.size()-1){
            //直接决策

            path.back() = leave_size;
            leave_size = 0;
            path.emplace_back(0);
        }else{
            //尝试决策
            leave_size -= 1;
            path.back() += 1;
            path.emplace_back(0);
        }
    }
}


#endif //DD4AVCPP_SKELETONFILLER_H
