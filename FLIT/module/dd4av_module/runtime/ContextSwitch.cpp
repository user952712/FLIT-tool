//
// Created by user on 2025/7/14.
//
#include <iostream>
#include "ContextSwitch.h"
asm(R"(
.global context_switch
context_switch:
    // 保存浮点状态
    stmxcsr 64(%rdi)         // 保存 MXCSR
    fnstcw 72(%rdi)          // 保存 FPU 控制字

    // 保存 XMM 寄存器 (XMM0-XMM15)
    movaps %xmm0,  80(%rdi)
    movaps %xmm1,  96(%rdi)
    movaps %xmm2,  112(%rdi)
    movaps %xmm3,  128(%rdi)
    movaps %xmm4,  144(%rdi)
    movaps %xmm5,  160(%rdi)
    movaps %xmm6,  176(%rdi)
    movaps %xmm7,  192(%rdi)
    movaps %xmm8,  208(%rdi)
    movaps %xmm9,  224(%rdi)
    movaps %xmm10, 240(%rdi)
    movaps %xmm11, 256(%rdi)
    movaps %xmm12, 272(%rdi)
    movaps %xmm13, 288(%rdi)
    movaps %xmm14, 304(%rdi)
    movaps %xmm15, 320(%rdi)

    // 保存整数寄存器 (修复位置冲突)
    movq %rbx,  0(%rdi)
    movq %rbp,  8(%rdi)
    movq %r12,  16(%rdi)
    movq %r13,  24(%rdi)
    movq %r14,  32(%rdi)
    movq %r15,  40(%rdi)

    // 保存栈指针和返回地址
    lea 8(%rsp), %rax        // 跳过返回地址
    movq %rax, 48(%rdi)     // 保存 RSP
    movq (%rsp), %rax        // 获取返回地址
    movq %rax, 56(%rdi)     // 保存 RIP

    // 加载新上下文
    // 恢复浮点状态
    ldmxcsr 64(%rsi)         // 恢复 MXCSR
    fldcw   72(%rsi)         // 恢复 FPU 控制字

    // 恢复 XMM 寄存器
    movaps 80(%rsi),  %xmm0
    movaps 96(%rsi),  %xmm1
    movaps 112(%rsi),  %xmm2
    movaps 128(%rsi),  %xmm3
    movaps 144(%rsi), %xmm4
    movaps 160(%rsi), %xmm5
    movaps 176(%rsi), %xmm6
    movaps 192(%rsi), %xmm7
    movaps 208(%rsi), %xmm8
    movaps 224(%rsi), %xmm9
    movaps 240(%rsi), %xmm10
    movaps 256(%rsi), %xmm11
    movaps 272(%rsi), %xmm12
    movaps 288(%rsi), %xmm13
    movaps 304(%rsi), %xmm14
    movaps 320(%rsi), %xmm15

    // 恢复整数寄存器
    movq 0(%rsi),   %rbx
    movq 8(%rsi),   %rbp
    movq 16(%rsi),  %r12
    movq 24(%rsi),  %r13
    movq 32(%rsi), %r14
    movq 40(%rsi), %r15

    // 恢复栈指针和跳转地址
    movq 48(%rsi), %rsp     // 恢复 RSP
    movq 56(%rsi), %rax     // 获取目标 RIP
    pushq %rax               // 将目标地址压栈
//
//    // 恢复参数寄存器 (可选)
//    movq 24(%rsi), %rdi      // 从保存区恢复 RDI
//    movq 32(%rsi), %rsi      // 从保存区恢复 RSI

    ret                      // 跳转到新上下文
)");
constexpr size_t stack_size = 1 << 23;
std::vector<uint8_t*> dyn_memory;
void init_context(Context *ctx, ThreadFunc func) {
    auto* stack_base = new uint8_t[stack_size];
    dyn_memory.emplace_back(stack_base);
    memset(ctx, 0, sizeof(Context));
    // 设置初始寄存器状态
    ctx->rip = reinterpret_cast<uint64_t>(func);

    // 栈向下增长，顶部对齐到16字节
    auto stack_top = reinterpret_cast<uint64_t>(stack_base + stack_size);
    stack_top &= ~0xF;  // 16字节对齐

    // 在栈顶创建初始栈帧
    auto* stack = reinterpret_cast<uint64_t*>(stack_top);
    *--stack = 0; // 无返回地址
    ctx->rsp = reinterpret_cast<uint64_t>(stack);
    // 初始化浮点状态
    ctx->fpucw = 0x037F; // 默认FPU控制字
    ctx->mxcsr = 0x1F80; // 默认MXCSR值
}
void delete_context(){
    for (auto array:dyn_memory) {
        delete[] array;
    }
    dyn_memory.clear();
}