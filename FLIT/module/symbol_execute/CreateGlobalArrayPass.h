//
// Created by user on 2025/7/15.
//
#include <llvm/IR/Constant.h>
#include <map>
#include "llvm/Pass.h"
#ifndef DD4AVPASS_CREATEGLOBALARRAYPASS_H
#define DD4AVPASS_CREATEGLOBALARRAYPASS_H


class CreateGlobalArrayPass : public llvm::ModulePass {
public:
    static char ID;
    std::map<std::string,int> priorities;
    bool is_thread = false;
    CreateGlobalArrayPass() : ModulePass(ID) {}

    bool runOnModule(llvm::Module &M) override;

private:
    llvm::Constant* createArrayInitializer(llvm::Module &M, std::vector<llvm::Function*> &elems,
                                           llvm::Type *type) ;

    llvm::Constant *
    createIntArrayInitializer(llvm::Module &M, const std::vector<uint32_t> &values, llvm::Type *elementType);
};
#endif //DD4AVPASS_CREATEGLOBALARRAYPASS_H
