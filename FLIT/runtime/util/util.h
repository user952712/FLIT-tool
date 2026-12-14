//
// Created by user on 2025/6/16.
//

#ifndef DD4AVCPP_UTIL_H
#define DD4AVCPP_UTIL_H

#include <iostream>
#include "Type.h"
#if NDEBUG
    #define DLOG(str)
#else
#define DLOG(str) printf("%s\n",str);
#endif
std::string get_env(const std::string& k);
void set_env(const std::string& k, const std::string& v);
template<class Rongqi>
void prints(const Rongqi& r){
    debugger<<"[";
    for (auto& ri:r) {
        debugger<<ri<<",";
    }
    debugger<<"]"<<std::endl;
}
template<>
void prints(const std::map<int,bool>& r);

decltype(debugger) & operator <<(decltype(debugger)& io,const event_it& it);
template<class Rongqi>
void prints_nozero(const Rongqi& r){
    debugger<<"[";
    for (auto& ri:r) {
        if(ri)
            debugger<<ri<<",";
    }
    debugger<<"]"<<std::endl;
}
template<class Rongqi>
void prints_uchar(const Rongqi& r){
    debugger<<"[";
    for (auto& ri:r) {
        debugger<<(int)ri<<",";
    }
    debugger<<"]"<<std::endl;
}
template<class Rongqi>
void prints_uchar_stream(const Rongqi& r,std::ostream & out){
    out<<"[";
    for (auto& ri:r) {
        out<<(int)ri<<",";
    }
    out<<"]"<<std::endl;
}
void print_line(const std::vector<event_it>& es);

void prints_input(const Store_Input_t& input);
template <typename  ios>
void prints_input_stream(const Store_Input_t &input,ios& in) {
    input.print(in);
}
void prints_input(const InputStruct &input);
void prints_exp_skip(const std::map<int,bool> &skip);
#endif //DD4AVCPP_UTIL_H
