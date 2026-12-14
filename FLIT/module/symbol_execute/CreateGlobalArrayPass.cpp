//
// Created by user on 2025/7/15.
//

#include <llvm/IR/Type.h>
#include <llvm/IR/Constants.h>
#include <iostream>
#include "CreateGlobalArrayPass.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/Support/raw_ostream.h"
#include "SourceLoader.h"
using namespace llvm;
char CreateGlobalArrayPass::ID =1;

bool CreateGlobalArrayPass::runOnModule(llvm::Module &M) {
    std::cout<<"Create Global var"<<std::endl;
    auto path = getenv("TEST_TYPE");
    assert(path);
    auto str_p = std::string{path};
    if (str_p=="interrupt"){
        sl::load_function_mes<false>();
    }else{
        sl::load_function_mes<true>();
    }
    auto& fun_mes = sl::function_mes;
    auto& Context = M.getContext();
    // 1. 收集符合条件的函数
    std::vector<llvm::Function*> targetFuncs;
    std::vector<uint32_t> targetPri;
    targetFuncs.resize(fun_mes.size());
    targetPri.resize(fun_mes.size());
    Type *voidType = Type::getVoidTy(M.getContext());

    auto index = 0;
    for(auto & pri:fun_mes){
        targetPri[index] = pri.second;
        auto *fun = M.getFunction(pri.first);
        if(!fun){
            std::cout<<"thread fun not found:"<<pri.first<<std::endl;
            exit(-1);
        }
        FunctionType *FTy = fun->getFunctionType();
        if(fun->isDeclaration()||FTy->getReturnType() != voidType ||FTy->getNumParams() != 0 ||FTy->isVarArg()){
            std::cerr<<"illegal fun"<<pri.first<<std::endl;
            exit(-1);
        }
        targetFuncs[index++] = fun;
    }

    {
        FunctionType *threadFuncType = FunctionType::get(voidType, false);
        Type *threadFuncPtrType = threadFuncType->getPointerTo();

        // 3. 创建私有存储数组
        ArrayType *arrayType = ArrayType::get(threadFuncPtrType, targetFuncs.size());
        Constant *arrayInitializer = createArrayInitializer(M, targetFuncs, threadFuncPtrType);
        //不会内存泄漏
        GlobalVariable *internalArray = new GlobalVariable(
                M,
                arrayType,
                true,  // constant
                GlobalValue::PrivateLinkage,
                arrayInitializer,
                "__thread_func_internal_array"
        );

        // 4. 创建公共全局指针 thread_functions
        Constant *zero = ConstantInt::get(Type::getInt32Ty(M.getContext()), 0);
        Constant *indices[] = {zero, zero};
        Constant *arrayPtr = ConstantExpr::getGetElementPtr(
                arrayType,
                internalArray,
                indices
        );

        new GlobalVariable(
                M,
                threadFuncPtrType->getPointerTo(),  // void(***)()
                true,  // constant pointer
                GlobalValue::ExternalLinkage,
                arrayPtr,
                "__thread_functions__"
        );
        new GlobalVariable(
                M,
                Type::getInt32Ty(M.getContext()),
                true,  // constant
                GlobalValue::ExternalLinkage,
                ConstantInt::get(Type::getInt32Ty(M.getContext()), targetFuncs.size()),
                "__thread_num__"
        );
    }
    {
        //创建优先级
        ArrayType *arrayType = ArrayType::get(Type::getInt32Ty(Context), targetFuncs.size());
        Constant *arrayInitializer = createIntArrayInitializer(M, targetPri, Type::getInt32Ty(Context));
        auto *internal_fun_mes_Array = new GlobalVariable(
                M,
                arrayType,
                true,  // constant
                GlobalValue::PrivateLinkage,
                arrayInitializer,
                "__thread_priorities_internal_array"
        );

        // 4. 创建公共全局指针 thread_functions
        Constant *zero_pri = ConstantInt::get(Type::getInt32Ty(M.getContext()), 0);
        Constant *indices_pri[] = {zero_pri, zero_pri};
        Constant *pri_arrayPtr = ConstantExpr::getGetElementPtr(
                arrayType,
                internal_fun_mes_Array,
                indices_pri
        );
        new GlobalVariable(
                M,
                pri_arrayPtr->getType(),
                true,  // constant pointer
                GlobalValue::ExternalLinkage,
                pri_arrayPtr,
                "__thread_priorities__"
        );
    }

    return true;
}
llvm::Constant *CreateGlobalArrayPass::createArrayInitializer(Module &M, std::vector<llvm::Function *> &elems,
                                                              llvm::Type *type) {
    std::vector<llvm::Constant*> elements;
    elements.reserve(elems.size());
    for (auto *F : elems) {
        // 将函数转换为目标指针类型
        elements.push_back(ConstantExpr::getBitCast(F, type));
    }
    return ConstantArray::get(
            ArrayType::get(type, elems.size()),
            elements
    );
}
llvm::Constant *CreateGlobalArrayPass::createIntArrayInitializer(Module &M,
                                          const std::vector<uint32_t> &values,
                                          llvm::Type *elementType) {
    std::vector<llvm::Constant*> elements;
    for (uint32_t value : values) {
        elements.push_back(ConstantInt::get(elementType, value));
    }
    ArrayType *arrayType = ArrayType::get(elementType, values.size());
    return ConstantArray::get(arrayType, elements);
}


