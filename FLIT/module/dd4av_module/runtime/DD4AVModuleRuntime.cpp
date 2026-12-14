//
// Created by user on 2025/7/12.
//
#include <iostream>
#include <cassert>
#include "OutterFunction.h"
#include "ContextSwitch.h"
#include "EventCache.h"
#include "list"
const std::vector<event_it>* exp_sch;
const Schedule* tar_sch;
int sch_index;
RunMes* rm;

std::vector<Context> thread_context;
Context main_context;
std::vector<bool> finished;
std::vector<int> exp_latest_event;
bool no_check;
bool in_same_skip;
//type == 0 : R
//        1 : W
//        2 : skip   address就为条件变量地址
//        3 : return

void __skip_inst_schedule__(int key,int tid,int line,bool decide,bool need_solved){
    //无条件执行  无需调度
    debugger2<<"__skip_inst_schedule__:"<<key<<std::endl;
    rm->act_skip.skip_list.emplace_back(key,decide,need_solved);
    rm->act_skip.mapping[key] = &(rm->act_skip.skip_list.back());//迭代器失效
    auto it = tar_sch->exp_skip.find(key);
    if(it!=tar_sch->exp_skip.end()&&it->second!=decide){
        in_same_skip = false;
    }
}
void __schedule__(int key,int line,int tid,int type,void* address,int len){
    if(__random__){
        __random_schedule__(key,line,tid,type,address,len);
        return;
    }
    debugger2<<"sch_index:"<<sch_index<<std::endl;
    debugger2<<"tid:"<<tid<<","<<"key:"<<key<<",line:"<<line<<std::endl;
    if(key==-1&&no_check){
        no_check = false;
    }else if(no_check){
        debugger2<<"execute: {line:"<<line<<", type:"<<(type==0?"R":(type==1?"W":"SKIP"))<<"}"<<std::endl;
        rm->act_sch.emplace_back(ec.get_cache(key,line,tid,type,(uint64_t)address,__thread_priorities__[tid]));
        if (in_same_skip){
            rm->last_diff_key_point = key;
        }
        return;
    }
    if (sch_index<exp_sch->size()&&(*exp_sch)[sch_index]->tid!=tid){
        debugger2<<"skip to isr:"<<(*exp_sch)[sch_index]->tid<<std::endl;
        if(key==-1){
            finished[tid] = true;
        }
        //切换
        context_switch(&thread_context[tid],&thread_context[(*exp_sch)[sch_index]->tid]);
        //回来就要重新判断  不能直接进去
        __schedule__(key,line,tid,type,address,len);
    }
    else if (key==-1){
        debugger2<<"execute to isr:"<<tid<<" end"<<std::endl;
        finished[tid] = true;
        //要么exp_sch便利完了 剩下个尾
        //要么exp_schedule[sch_index]==isr 轮到该线程执行，但该线程已经执行完成了.
        //无论那种情况  都需要手动调动
        if (sch_index>=exp_sch->size()){
            //找下一个未完成线程执行;
            bool selected = false;
            if(is_interrupt){
                //必须严格按照调用栈弹出
                //向前查找第一个未执行完的isr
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
                        debugger2<<"back to isr"<<tid<<std::endl;
                        context_switch(&thread_context[tid], &thread_context[tar_tid]);
                        break;
                    }
                }
            }
            //调用栈为空  则随机选择
            if(!selected) {
                bool thread_execute = false;
                for (int i = 0; i < __thread_num__; ++i) {
                    if (!finished[i]) {
                        thread_execute = true;
                        debugger2<<"select isr"<<tid<<std::endl;
                        context_switch(&thread_context[tid], &thread_context[i]);
                        break;
                    }
                }
                if (!thread_execute) {
                    debugger2 << "skip to main" << std::endl;
                    //该回跳至main中了
                    context_switch(&thread_context[tid], &main_context);
                }
            }
        }else{
            //走到这一部说明 该当前线程执行，但当前线程已经结束
            sch_index++;
            __schedule__(key,line,tid,type,address,len);
        }
    }
    else{
        //处理少点和多点
        if(sch_index<exp_sch->size()&&(*exp_sch)[sch_index]->key!=key){
            debugger2<<"different path"<<std::endl;
            bool is_less = false;
            //少点
            for(int i = sch_index+1;i<exp_sch->size();i++){
                if((*exp_sch)[i]->key==key){
                    //漏点
                    sch_index = i;
                    is_less = true;
                    break;
                }
            }
           if(!is_less){
               //多点  该多点为事件多点，不包含尾后多点
               sch_index--;
           }
        }
        sch_index++;
        debugger2<<"execute: {line:"<<line<<", type:"<<(type==0?"R":(type==1?"W":"SKIP"))<<"}"<<std::endl;
        if(exp_latest_event[tid]==key){
            no_check = true;
        }
        rm->act_sch.emplace_back(ec.get_cache(key,line,tid,type,(uint64_t)address,__thread_priorities__[tid]));
        if (in_same_skip){
            rm->last_diff_key_point = key;
        }
    }
}
void init(const Schedule &sch){
    tar_sch = &sch;
    exp_sch = &sch.exp_sch;
    sch_index = 0;
    finished.clear();
    finished.resize(__thread_num__, false);
    thread_context.clear();
    thread_context.resize(__thread_num__);
    for (int i = 0; i < __thread_num__; ++i) {
        init_context(&thread_context[i],__thread_functions__[i]);
    }
    exp_latest_event.resize(__thread_num__,-1);
    for(auto& e:*exp_sch){
        exp_latest_event[e->tid] = e->key;
    }
    no_check = false;
    in_same_skip = true;
}
void traceback(RunMes &dest){
    debugger2<<"traceback"<<std::endl;
    dest.thread_num = __thread_num__;
    auto& res = __get_input__();
    dest.act_input = (Store_Input_t)__get_input__();
}
void __execute_schedule__(const Schedule &sch,RunMes &dest) {
    debugger2<<"__execute_schedule__"<<std::endl;
    //初始化
    init(sch);
    rm = &dest;
    assert(__thread_num__>0);
    if (!sch.exp_sch.empty()){
        //正常执行
        //thread_functions[sch.exp_key.front()]();
        //!!!绝对不能使用调用执行，否则无法返回主程序!!!
        context_switch(&main_context,&thread_context[sch.exp_sch.front()->tid]);
    }else{
        //顺序执行
        context_switch(&main_context,&thread_context[0]);
    }
    traceback(dest);
    debugger2<<"delete_context"<<std::endl;
    delete_context();
}

void __dd4av_assert_fail__(int line,int isr){
    rm->dump_mes = std::make_shared<dump_mest>();
    rm->dump_mes->dump_reason = dump_mest::ASSERT;
    rm->dump_mes->dump_line = line;
    //切回main中
    context_switch(&thread_context[isr],&main_context);
}

