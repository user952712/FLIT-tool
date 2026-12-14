//
// Created by user on 2025/6/18.
//

#ifndef DD4AVCPP_INTERRUPTMODULEFILTER_H
#define DD4AVCPP_INTERRUPTMODULEFILTER_H

#include <vector>
#include <string>
#include "map"
#include "util.h"
/**
 * 过滤掉不可能的骨架
 * */
 template <typename T>
class InterruptModuleFilter {
public:
    void filter(const std::vector<T> &prefix,std::vector<std::vector<T>> &ske,std::map<int,int>& pri_mapping);
};
template<typename T>
void InterruptModuleFilter<T>::filter(const std::vector<T> &prefix, std::vector<std::vector<T>>& ske,std::map<int,int>& pri_mapping)  {
    //不能出现H L H
    debugger2<<"InterruptModuleFilter erase ske(has prefix):"<<std::endl;
    for (int i = 0; i < ske.size(); ++i) {
        auto cpy = prefix;
        cpy.insert(cpy.end(),ske[i].begin(),ske[i].end());
        for (int j = 0; j < cpy.size(); ++j) {
            auto& isr = cpy[j];
            auto pri = pri_mapping[isr];
            bool has_low_insert = false;
            bool erase = false;
            for (int k = j + 1; k < cpy.size(); ++k) {
                if (cpy[k]==isr){                                  //pri_mapping[cpy[k]]==pri
                    if (has_low_insert) {
//                        删除该骨架
                        debugger2<<"[";
                        for (auto& s:cpy) {
                            debugger2<<s<<",";
                        }
                        debugger2<<"]"<<std::endl;
                        ske.erase(ske.begin()+i);
                        erase = true;
                        i--;
                    }
                    break;
                }else if (pri_mapping[cpy[k]]<=pri){
                    has_low_insert = true;
                }
            }
            if (erase) break;
        }
    }
    debugger2<<"InterruptModuleFilter end"<<std::endl;
}

#endif //DD4AVCPP_INTERRUPTMODULEFILTER_H
