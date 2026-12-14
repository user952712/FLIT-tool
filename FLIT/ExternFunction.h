//
// Created by user on 2025/7/8.
//

#ifndef DD4AVPASS_EXTERNFUNCTION_H
#define DD4AVPASS_EXTERNFUNCTION_H

#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Module.h>

using DD4AVFunction = llvm::FunctionCallee;
struct DD4AV_Runtime{
    explicit DD4AV_Runtime(llvm::Module &M);
    DD4AVFunction dd4av_main;
};
#endif //DD4AVPASS_EXTERNFUNCTION_H
