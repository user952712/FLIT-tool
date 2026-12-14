//
// Created by user on 2025/7/12.
//

#ifndef DD4AVPASS_OUTTERFUNCTION_H
#define DD4AVPASS_OUTTERFUNCTION_H

#include "SharedType.h"
//输出函数
extern "C"{
    void __execute_schedule__(const Schedule& sch,RunMes& dest);
    void __execute_schedule_random__(RunMes& dest);
    void __skip_inst_schedule__(int key,int tid,int line,bool decide,bool need_solved);
    //type: 0 -> R  1 -> W  2 -> 其他
    void __schedule__(int key,int line,int tid,int type,void* address,int len);
    void __dd4av_assert_fail__(int line,int tid);
    void __random_schedule__(int key,int line,int tid,int type,void* address,int len);
    event_it __get_cache_event__(int key);
    extern bool is_prefix;

    //输入函数
    extern const ThreadFunc* __thread_functions__;
    extern const int __thread_num__;
    extern const int * __thread_priorities__;
    extern bool is_interrupt;
    extern InputStruct & __get_input__();
}



extern bool __random__;

#endif //DD4AVPASS_OUTTERFUNCTION_H
