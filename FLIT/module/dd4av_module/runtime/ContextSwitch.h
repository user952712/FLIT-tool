//
// Created by user on 2025/7/14.
//

#ifndef DD4AVPASS_CONTEXTSWITCH_H
#define DD4AVPASS_CONTEXTSWITCH_H

#include <cstdint>
#include <cstring>
#include "SharedType.h"
struct Context {
    uint64_t rbx;
    uint64_t rbp;
    uint64_t r12;
    uint64_t r13;
    uint64_t r14;
    uint64_t r15;
    uint64_t rsp;       // 栈指针
    uint64_t rip;       // 指令指针
    uint64_t mxcsr;     // MXCSR控制寄存器
    uint64_t fpucw;     // FPU控制字
    // 浮点寄存器按16字节对齐
    alignas(16) uint8_t xmm_regs[256]; // XMM0-XMM15
};
// 线程切换函数：保存当前上下文，加载新上下文
extern "C" void context_switch(Context* old_ctx, Context* new_ctx);
void init_context(Context* ctx, ThreadFunc func) ;
void delete_context();
#endif //DD4AVPASS_CONTEXTSWITCH_H
