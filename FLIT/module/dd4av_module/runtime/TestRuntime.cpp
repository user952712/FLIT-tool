//
// Created by user on 2025/8/22.
//
#include <cassert>
#include <algorithm>
#include "ContextSwitch.h"
#include "EventCache.h"
#include "OutterFunction.h"

size_t rand_seed;
struct pri_thread{
    int tid;
    Context* context;
    int pri;

    pri_thread() = default;

    pri_thread(int tid, Context *context, int pri) : tid(tid), context(context), pri(pri) {}
};
std::vector<pri_thread> threads_by_pri;


extern  RunMes* rm;
extern std::vector<Context> thread_context;
extern Context main_context;
extern std::vector<bool> finished;

bool __random__;
void _random_init_(){
    __random__ = true;
    finished.resize(__thread_num__, false);
    thread_context.clear();
    thread_context.resize(__thread_num__);
    for (int i = 0; i < __thread_num__; ++i) {
        init_context(&thread_context[i],__thread_functions__[i]);
    }
    threads_by_pri.clear();
    for (int i = 0; i < __thread_num__; ++i) {
        threads_by_pri.emplace_back(i,&thread_context[i],__thread_priorities__[i]);
    }
    std::sort(threads_by_pri.begin(),threads_by_pri.end(),
              [](const pri_thread & first,const pri_thread & second)->bool{
                  return first.pri<second.pri;
    });


}
void __traceback__random__(RunMes &dest){
    debugger<<"traceback"<<std::endl;
    dest.thread_num = __thread_num__;
    delete_context();
}
void __random_schedule__(int key,int line,int tid,int type,void* address,int len){
    //决定是否跳转
    auto it = std::find_if(threads_by_pri.begin(),threads_by_pri.end(),[tid](const pri_thread& pt)->bool {
        return tid ==pt.tid;
    });
    if(key!=-1){
        rm->act_sch.emplace_back(ec.get_cache(key,line,tid,type,(uint64_t)address,__thread_priorities__[tid]));
        auto tar = rand()%(threads_by_pri.end()-it)+it;
        if (tar==it){
            //不跳
        }else{
            //context_switch(tar->context,&main_context);
            context_switch(it->context,tar->context);
        }
    }else{
        //一定得跳
        finished[tid] = true;
        //必须先将调用栈清空

        bool selected =false;
        for(int i = rm->act_sch.size()-1;i>=0;i--){
            auto tar_tid = rm->act_sch[i]->tid;
            if(tar_tid==tid){
                continue;
            }
            if(__thread_priorities__[tar_tid]>=__thread_priorities__[tid]){
                break;
            }
            if (!finished[tar_tid]){
                selected = true;
                context_switch(&thread_context[tid], &thread_context[tar_tid]);
            }
        }
        if(!selected) {
            bool thread_execute = false;
            for (int i = 0; i < __thread_num__; ++i) {
                if (!finished[i]) {
                    thread_execute = true;
                    context_switch(&thread_context[tid], &thread_context[i]);
                    break;
                }
            }
            if (!thread_execute) {
                debugger << "skip to main" << std::endl;
                //该回跳至main中了
                context_switch(&thread_context[tid], &main_context);
            }
        }
    }
}
void __execute_schedule_random__(RunMes& dest){
    std::cout<<"__execute_schedule_random__"<<std::endl;

    //初始化
    _random_init_();
    rm = &dest;

    //获取地一个函数的地址作为rand种子
    assert(__thread_num__>0);
    rand_seed = (unsigned long)(__thread_functions__[__thread_num__-1]);
    srand(rand_seed);

    int  skip_isr = rand()%__thread_num__;
    __random__ = true;
    context_switch(&main_context,&thread_context[skip_isr]);
    __random__ = false;

    __traceback__random__(dest);
}
event_it __get_cache_event__(int key){
    return ec.get_cache(key);
}