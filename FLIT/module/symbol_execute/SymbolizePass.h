//
// Created by user on 2025/6/10.
//

#ifndef TOOL_SYMBOLIC_INSTRUCTMENT_PASS_H
#define TOOL_SYMBOLIC_INSTRUCTMENT_PASS_H
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/ValueMap.h>
#include <llvm/Pass.h>
#include <iostream>
#include "set"
#include "SourceLoader.h"
extern int key_index;
extern int input_index;
extern std::map<std::string,int> mapping;
class SymbolizePass : public llvm::FunctionPass {
public:
    static char ID;
    SymbolizePass();

    virtual bool doInitialization(llvm::Module &M) override;
    virtual bool runOnFunction(llvm::Function &F) override;

    ~SymbolizePass() override;
};



#endif //TOOL_SYMBOLIC_INSTRUCTMENT_PASS_H
