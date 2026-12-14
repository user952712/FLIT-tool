//
// Created by user on 2025/6/16.
//
#include "util.h"
#include <cstdlib>
#include <string>

std::string get_env(const std::string &k) {
    auto res = getenv(k.c_str());
    return res?res:"";
}

void set_env(const std::string &k, const std::string &v) {
    // 设置环境变量 (跨平台处理)
//    DLOG("set env:")
//    DLOG((k+":"+v).c_str())
#if defined(_WIN32)
    _putenv_s("EPOCH", "0");
#else
    setenv(k.c_str(), v.c_str(), 1);  // 1 表示覆盖已存在值
#endif
}

decltype(debugger) & operator <<(decltype(debugger)& io,const event_it& it){
io<<it->line<<"("<<it->tid<<")";
return io;
}
void print_line(const std::vector<event_it>& es){
    debugger<<"[";
    for(auto &e:es){
    debugger<<e->line<<",";
    }
    debugger<<"]"<<std::endl;
}

void prints_input(const Store_Input_t &input) {
    input.print(debugger);
}
void prints_input(const InputStruct &input) {
    debugger<<"{";
    for(auto &[k,v]:input){
        debugger<<"["<<k<<":"<<(int)v<<"],";
    }
    debugger<<"}"<<std::endl;
}
void prints_exp_skip(const std::map<int,bool> &skip) {
    debugger<<"{";
    for(auto &[k,v]:skip){
        debugger<<"["<<k<<":"<<(int)v<<"],";
    }
    debugger<<"}"<<std::endl;
}

template<>
void prints(const std::map<int,bool>& r){
    debugger<<"[";
    for (auto& ri:r) {
    debugger<<"("<<ri.first<<":"<<ri.second<<")"<<",";
    }
    debugger<<"]"<<std::endl;
}