//
// Created by user on 2025/7/14.
//

#include <fstream>
#include <iostream>
#include "ForceInlinePass.h"
using namespace llvm;
char ForceInlinePass::ID = 0;
bool ForceInlinePass::runOnModule(llvm::Module &M) {
    std::cout<<"Force inline"<<std::endl;
    load_priorities();
    bool res = false;
    for(auto &p:priorities){
        Function *F = M.getFunction(p.first);
        if (!F || F->isDeclaration()) {
            std::cerr<<"not found fun:"<<p.first<<std::endl;
            return false;
        }
        std::cout<<"inline fun:"<<F->getName().str()<<std::endl;
        if (processFunction(*F, MaxDepth)){
            res = true;
        }
    }
    return res;
}
void ForceInlinePass::load_priorities() {
    auto pp = getenv("TEST_FUNCTION_MES_PATH");
    if (!pp){
        std::cerr<<"TEST_FUNCTION_MES_PATH not set"<<std::endl;
        exit(-1);
    }
    std::ifstream in{pp};
    std::string line;
    while (std::getline(in,line)){
        auto split = line.find(':');
        if (split==std::string::npos){
            std::cerr<<"priority.txt formal error: "<<line<<std::endl;
            exit(-1);
        }
        priorities.emplace(line.substr(0,split),std::atoi(line.substr(split+1).c_str()));
    }
}
bool ForceInlinePass::processFunction(llvm::Function &F, int MaxDepth) {
    bool Changed = false;
    int CurrentDepth = MaxDepth;

    while (CurrentDepth > 0) {
        SmallVector<CallInst *, 16> Calls;

        // 重新扫描函数（内联后结构已变化）
        for (auto &BB : F) {
            for (auto &I : BB) {
                if (auto *CI = dyn_cast<CallInst>(&I)) {
                    if (Function *Callee = CI->getCalledFunction()) {
                        if (!Callee->isDeclaration() && Callee != &F) {
                            Calls.push_back(CI);
                        }
                    }
                }
            }
        }

        if (Calls.empty()) break;  // 无更多调用

        bool InlinedAny = false;
        for (CallInst *CI : Calls) {
            // 二次验证有效性（内联可能使指针失效）
            if (CI->isDroppable()) continue;

            Function *Callee = CI->getCalledFunction();
            if (!Callee || Callee->isDeclaration() || Callee == &F) continue;
            InlineFunctionInfo IFI;
            if (InlineFunction(*CI, IFI).isSuccess()) {
                Changed = true;
                InlinedAny = true;
                // 重要：不再递归，由外层循环处理
            }
        }

        if (!InlinedAny) break;  // 本轮未内联任何函数
        CurrentDepth--;
    }
    return Changed;
}