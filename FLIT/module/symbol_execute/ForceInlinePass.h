//
// Created by user on 2025/7/14.
//
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/SetVector.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/Pass.h"
#include "llvm/Transforms/Utils/Cloning.h"
//#include "llvm/Transforms/Utils/InlineFunction.h"
#ifndef DD4AVPASS_FORCEINLINEPASS_H
#define DD4AVPASS_FORCEINLINEPASS_H
class ForceInlinePass: public llvm::ModulePass  {
    static char ID;
    int MaxDepth;           // 最大内联深度
    std::map<std::string,int> priorities;
public:
    ForceInlinePass() : ModulePass(ID), MaxDepth(100) {}

    bool runOnModule(llvm::Module &M) override;

    bool processFunction(llvm::Function &F, int Depth);

    void load_priorities();
};


#endif //DD4AVPASS_FORCEINLINEPASS_H
