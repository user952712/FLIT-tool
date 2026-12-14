//
// Created by user on 2025/7/12.
//
#include <fstream>
#include <iostream>
#include <llvm/Transforms/Utils/ModuleUtils.h>
#include "DD4AVModulePass.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/DataLayout.h"
using namespace llvm;
char DD4AVModulePass::ID = 1;
struct thread_mes {
    int tid;
    std::string fun_name;
    int priority;
};
std::vector<thread_mes> getThreadInfo(llvm::Module &M) {
    std::vector<thread_mes> result;

    // 1. 获取线程数量全局变量 __thread_num__
    llvm::GlobalVariable *threadNumGV = M.getNamedGlobal("__thread_num__");
    if (!threadNumGV) {
        llvm::errs() << "Warning: __thread_num__ not found\n";
        return result;
    }

    // 2. 解析线程数量
    auto *numThreadsCI = llvm::dyn_cast<llvm::ConstantInt>(threadNumGV->getInitializer());
    if (!numThreadsCI) {
        llvm::errs() << "Warning: __thread_num__ is not a constant integer\n";
        return result;
    }
    uint64_t numThreads = numThreadsCI->getZExtValue();

    // 3. 获取函数指针数组全局变量 __thread_functions__
    llvm::GlobalVariable *funcPtrGV = M.getNamedGlobal("__thread_functions__");
    if (!funcPtrGV) {
        llvm::errs() << "Warning: __thread_functions__ not found\n";
        return result;
    }

    // 4. 获取优先级数组全局变量 __thread_priorities__
    llvm::GlobalVariable *priPtrGV = M.getNamedGlobal("__thread_priorities__");
    if (!priPtrGV) {
        llvm::errs() << "Warning: __thread_priorities__ not found\n";
        return result;
    }

    // 5. 解析函数指针数组
    auto *funcArrayPtr = llvm::dyn_cast<llvm::Constant>(funcPtrGV->getInitializer());
    if (!funcArrayPtr) {
        llvm::errs() << "Warning: __thread_functions__ initializer not constant\n";
        return result;
    }

    // 获取底层存储数组 (__thread_func_internal_array)
    llvm::GlobalVariable *funcArrayGV = nullptr;
    if (auto *gep = llvm::dyn_cast<llvm::ConstantExpr>(funcArrayPtr)) {
        if (gep->getOpcode() == llvm::Instruction::GetElementPtr) {
            funcArrayGV = llvm::dyn_cast<llvm::GlobalVariable>(gep->getOperand(0));
        }
    }

    if (!funcArrayGV || funcArrayGV->getName() != "__thread_func_internal_array") {
        llvm::errs() << "Warning: __thread_func_internal_array not found\n";
        return result;
    }

    // 6. 解析优先级数组
    auto *priArrayPtr = llvm::dyn_cast<llvm::Constant>(priPtrGV->getInitializer());
    if (!priArrayPtr) {
        llvm::errs() << "Warning: __thread_priorities__ initializer not constant\n";
        return result;
    }

    // 获取底层存储数组 (__thread_priorities_internal_array)
    llvm::GlobalVariable *priArrayGV = nullptr;
    if (auto *gep = llvm::dyn_cast<llvm::ConstantExpr>(priArrayPtr)) {
        if (gep->getOpcode() == llvm::Instruction::GetElementPtr) {
            priArrayGV = llvm::dyn_cast<llvm::GlobalVariable>(gep->getOperand(0));
        }
    }

    if (!priArrayGV || priArrayGV->getName() != "__thread_priorities_internal_array") {
        llvm::errs() << "Warning: __thread_priorities_internal_array not found\n";
        return result;
    }

    // 7. 提取函数指针数组初始化器（处理不同类型）
    llvm::Constant *funcInit = funcArrayGV->getInitializer();
    if (!funcInit) {
        llvm::errs() << "Warning: __thread_func_internal_array has no initializer\n";
        return result;
    }

    // 8. 提取优先级数组初始化器（处理不同类型）
    llvm::Constant *priInit = priArrayGV->getInitializer();
    if (!priInit) {
        llvm::errs() << "Warning: __thread_priorities_internal_array has no initializer\n";
        return result;
    }

    // 10. 遍历所有线程信息
    for (uint64_t tid = 0; tid < numThreads; ++tid) {
        thread_mes info;
        info.tid = static_cast<int>(tid);

        // 11. 提取函数信息
        llvm::Constant *funcElement = funcInit->getAggregateElement(tid);
        if (!funcElement) continue;

        // 处理可能的bitcast
        llvm::Function *func = nullptr;
        if (auto *bitcast = llvm::dyn_cast<llvm::ConstantExpr>(funcElement)) {
            if (bitcast->getOpcode() == llvm::Instruction::BitCast) {
                func = llvm::dyn_cast<llvm::Function>(bitcast->getOperand(0));
            }
        } else {
            func = llvm::dyn_cast<llvm::Function>(funcElement);
        }

        if (!func) continue;
        info.fun_name = func->getName().str();

        // 12. 提取优先级信息 - 正确方法
        llvm::Constant *priElement = nullptr;

        // 方法1: 使用getAggregateElement
        priElement = priInit->getAggregateElement(tid);

        // 方法2: 如果方法1失败，尝试ConstantDataArray
        if (!priElement && llvm::isa<llvm::ConstantDataArray>(priInit)) {
            auto *cda = llvm::cast<llvm::ConstantDataArray>(priInit);
            if (tid < cda->getNumElements()) {
                priElement = cda->getElementAsConstant(tid);
            }
        }

        if (!priElement) {
            llvm::errs() << "Warning: Failed to get priority element for TID " << tid << "\n";
            continue;
        }

        // 转换为ConstantInt
        auto *priority = llvm::dyn_cast<llvm::ConstantInt>(priElement);
        if (!priority) {
            // 处理可能存在的类型转换
            if (auto *constExpr = llvm::dyn_cast<llvm::ConstantExpr>(priElement)) {
                if (constExpr->getOpcode() == llvm::Instruction::IntToPtr ||
                    constExpr->getOpcode() == llvm::Instruction::PtrToInt) {
                    priority = llvm::dyn_cast<llvm::ConstantInt>(constExpr->getOperand(0));
                }
            }
        }

        if (!priority) {
            llvm::errs() << "Warning: Priority element is not ConstantInt for TID " << tid << "\n";
            continue;
        }

        info.priority = static_cast<int>(priority->getSExtValue());
        result.push_back(info);
    }

    return result;
}
void DD4AVModulePass::load_thread_mes(Module &m){
    if (load_module_set.find(m.getName().str())==load_module_set.end()){
        load_module_set.emplace(m.getName().str());
        auto infos = getThreadInfo(m);
        for (auto& info:infos) {
            std::cout<<info.fun_name<<":"<<info.tid<<std::endl;
            mapping[info.fun_name] = info.tid;
        }
    }
}
bool DD4AVModulePass::runOnFunction(Function &F) {
    load_thread_mes(*F.getParent());
    auto it =  mapping.find(F.getName().str());
    if(it==mapping.end()){
        //仅仅针对函数进行插装
        return false;
    }
    // 跳过函数声明（只有定义）
    if (F.isDeclaration())
        return false;
    Module *M = F.getParent();
    LLVMContext &Context = M->getContext();

    // 获取或创建插桩函数声明
    FunctionCallee instrumentFunc = M->getOrInsertFunction(
            "__schedule__",
            Type::getVoidTy(Context),
            Type::getInt32Ty(Context),
            Type::getInt32Ty(Context),
            Type::getInt32Ty(Context),
            Type::getInt32Ty(Context),
            Type::getInt8PtrTy(Context),
            Type::getInt32Ty(Context)
    );
    auto *hookFunc = dyn_cast<Function>(instrumentFunc.getCallee());
    bool changed = false;
    IRBuilder<> Builder(Context);
    for (BasicBlock &BB : F) {
        for (auto I = BB.begin(); I != BB.end(); ) {
            Instruction *Inst = &*I++;
            Builder.SetInsertPoint(Inst);
            DataLayout layout = Inst->getModule()->getDataLayout();
            //xx 处理全局变量写操作
            if (auto *SI = dyn_cast<StoreInst>(Inst)) {
                Value *Ptr = SI->getPointerOperand();
                if (auto dl = SI->getDebugLoc()) {
                    auto t = SI->getValueOperand()->getType();
                    size_t len = layout.getTypeStoreSize(t);
                    Value *castAddr = Builder.CreatePointerCast(
                            Ptr, Type::getInt8PtrTy(Context));
                    if(dl.getLine()==98){
                        std::cout<<F.getName().str()<<":"<<it->second<<std::endl;
                    }
                    Builder.CreateCall(hookFunc, {Builder.getInt32(key++),
                                                  Builder.getInt32(dl.getLine()),
                                                  Builder.getInt32(it->second),//tid
                                                  Builder.getInt32(1),
                                                  castAddr,
                                                  Builder.getInt32(len)
                    });
                    changed = true;
                }
            }
//                if (isGlobalAccess(Ptr)) {
//                    if (auto dl = SI->getDebugLoc()){
//                        Value *castAddr = Builder.CreatePointerCast(
//                                Ptr, Type::getInt8PtrTy(Context));
//                        Builder.CreateCall(hookFunc,{Builder.getInt32(key++),
//                                                     Builder.getInt32(dl.getLine()),
//                                                     Builder.getInt32(it->second),//tid
//                                                     Builder.getInt32(1),
//                                                     castAddr
//                        });
//                        changed = true;
//                    }else{
//                        std::cerr<<"error debug message not found"<<std::endl;
//                    }
//                }
//            }//xx 处理全局变量读操作
            else if (auto *LI = dyn_cast<LoadInst>(Inst)) {
                Value *Ptr = LI->getPointerOperand();
                if (auto dl = LI->getDebugLoc()){
                    auto t = LI->getType();
                    size_t len = layout.getTypeStoreSize(t);
                    Value *castAddr = Builder.CreatePointerCast(
                                Ptr, Type::getInt8PtrTy(Context));
                    Builder.CreateCall(hookFunc,{Builder.getInt32(key++),
                                                     Builder.getInt32(dl.getLine()),
                                                     Builder.getInt32(it->second),
                                                     Builder.getInt32(0),
                                                     castAddr,
                                                     Builder.getInt32(len)
                    });
                    changed = true;
                }
//                if (isGlobalAccess(Ptr)) {
//                    if (auto dl = LI->getDebugLoc()){
//                        Value *castAddr = Builder.CreatePointerCast(
//                                Ptr, Type::getInt8PtrTy(Context));
//                        Builder.CreateCall(hookFunc,{Builder.getInt32(key++),
//                                                     Builder.getInt32(dl.getLine()),
//                                                     Builder.getInt32(it->second),
//                                                     Builder.getInt32(0),
//                                                     castAddr
//                                                     });
//                        changed = true;
//                    }else{
//                        std::cerr<<"error debug message not found"<<std::endl;
//                    }
            }
            else if (isa<ReturnInst>(Inst)) {
                if (auto dl = Inst->getDebugLoc()){
                    Value *nullPtr = ConstantPointerNull::get(Type::getInt8PtrTy(Context));
                    Builder.CreateCall(hookFunc,{Builder.getInt32(-1),
                                                 Builder.getInt32(dl.getLine()),
                                                 Builder.getInt32(it->second),
                                                 Builder.getInt32(3),
                                                 nullPtr,
                                                 Builder.getInt32(-1)
                    });
                    changed = true;
                }else{
                    std::cerr<<"error debug message not found"<<std::endl;
                }
            }
        }
    }
    return changed;
}
bool DD4AVModulePass::isGlobalAccess(llvm::Value *V) {
    if (auto *GV = dyn_cast<GlobalVariable>(V))
        return true;

    // 处理GEP指令的情况（例如全局数组）
    if (auto *GEP = dyn_cast<GetElementPtrInst>(V)) {
        return isa<GlobalVariable>(GEP->getPointerOperand());
    }
    return false;
}