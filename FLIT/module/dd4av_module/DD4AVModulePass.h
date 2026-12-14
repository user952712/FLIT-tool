//
// Created by user on 2025/7/12.
//

#ifndef DD4AVPASS_DD4AVMODULEPASS_H
#define DD4AVPASS_DD4AVMODULEPASS_H

#include <llvm/Pass.h>
#include <llvm/IR/Constant.h>
#include <llvm/IR/DerivedTypes.h>
#include <map>
#include <llvm/IR/IRBuilder.h>
#include <set>
#include "iostream"
#include "fstream"
class DD4AVModulePass: public llvm::FunctionPass {
public:
    static char ID;
    DD4AVModulePass() : FunctionPass(ID) {
        std::ifstream in{"key_index"};
        in >> key;
    }
    bool runOnFunction(llvm::Function &F) override;
    int key = 0;
    std::map<std::string,int> mapping;
    std::set<std::string> load_module_set;
private:
    // 检查是否访问全局变量
    bool isGlobalAccess(llvm::Value *V);

    void load_thread_mes(llvm::Module &m);
};


#endif //DD4AVPASS_DD4AVMODULEPASS_H
