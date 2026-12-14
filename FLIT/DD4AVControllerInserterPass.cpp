#include "DD4AVControllerInserterPass.h"

#include <iostream>
#include <llvm/IR/IRBuilder.h>
#include <fstream>
#include "ExternFunction.h"
#include "llvm/IR/Instructions.h"
#include "llvm/Support/raw_os_ostream.h"  // LLVM 的适配器
char DD4AVControllerInserterPass::ID = 2;
void replace_assert_with_dd4av_assert(llvm::Module &M);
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
    llvm::ConstantInt *numThreadsCI = llvm::dyn_cast<llvm::ConstantInt>(threadNumGV->getInitializer());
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
void DD4AVControllerInserterPass::replace_assert_with_dd4av_assert(llvm::Module &M){
    std::cout<<"replace_assert_with_dd4av_assert"<<std::endl;
    using namespace llvm;
    auto& Context = M.getContext();
    auto infos = getThreadInfo(M);
    std::map<std::string,int> mapping;
    for (auto& info:infos) {
        mapping[info.fun_name] = info.tid;
    }
    std::cout<<"infos size:"<<infos.size()<<std::endl;
    FunctionType * dd4avAssertFuncType= FunctionType::get(
            Type::getVoidTy(M.getContext()),
            {Type::getInt32Ty(Context),Type::getInt32Ty(Context)},
            false);
    Function *dd4avAssertFunc = Function::Create(
            dd4avAssertFuncType, GlobalValue::ExternalLinkage,
            "__dd4av_assert_fail__", &M);

    for (auto& f:M) {
        if (f.getName()=="__assert_fail"){
            continue;
        }
        auto it = mapping.find(f.getName().str());
        if (it==mapping.end()) {
            continue;
        }
        int id = it->second;
        for (auto& bb:f) {
            // 安全迭代：使用显式迭代器
            auto instIter = bb.begin();
            while (instIter != bb.end()) {
                Instruction* inst = &*instIter;  // 获取当前指令
                ++instIter;  // 关键！先递增迭代器再修改指令
                // 检查是否为assert调用
                if (CallInst* callInst = dyn_cast<CallInst>(inst)) {
                    Function* calledFunc = callInst->getCalledFunction();
                    if (!calledFunc || calledFunc->getName() != "__assert_fail")
                        continue;
                    // 准备新参数：行号 + 优先级
                    Value* lineNo = callInst->getArgOperand(2);
                    Value* idVal = ConstantInt::get(Type::getInt32Ty(Context), id);
                    Value* newArgs[] = { lineNo, idVal};

                    // 创建新的assert调用
                    CallInst* newCall = CallInst::Create(
                            dd4avAssertFuncType,
                            dd4avAssertFunc,
                            newArgs,
                            "",
                            callInst  // 插入在旧指令前
                    );
                    newCall->copyMetadata(*callInst);  // 复制元数据

                    // 安全删除旧指令（此时迭代器已指向下一指令）
                    callInst->eraseFromParent();
                }
            }
        }
    }
}

bool DD4AVControllerInserterPass::runOnModule(llvm::Module &M) {
    std::cout<<"insert DD4AV Controller"<<std::endl;
    replace_main(M);
    make_reset_function(M);
    replace_assert_with_dd4av_assert(M);
    return true;
}

void make_reset_function(llvm::Module &M){
    std::cout<<"make reset function"<<std::endl;
    using namespace llvm;
    auto& Context = M.getContext();
    FunctionType *InitFuncType = FunctionType::get(
            Type::getVoidTy(M.getContext()), false);
    Function *InitFunc = Function::Create(
            InitFuncType, GlobalValue::ExternalLinkage,
            "__reset_global_var__", &M);
    BasicBlock *EntryBB = BasicBlock::Create(
            M.getContext(), "reset_entry", InitFunc);
    IRBuilder<> Builder(EntryBB);
    for (GlobalVariable &GV : M.globals()) {
        // 跳过常量、LLVM内部变量、函数和线程局部变量
        if (GV.isConstant() || GV.getName().startswith("llvm.") ||
            GV.getValueType()->isFunctionTy() ||
            GV.getThreadLocalMode() != GlobalVariable::NotThreadLocal) {
            continue;
        }

        // 4. 生成对应类型的初始值
//        Type *ValType = GV.getValueType();
//        Constant *InitVal = Constant::getNullValue(ValType);
        // 优先使用全局变量自带的初始化器
        Constant *InitVal = GV.getInitializer();
        // 5. 插入存储指令进行初始化
        Builder.CreateStore(InitVal, &GV);
    }
    // 6. 结束函数
    Builder.CreateRetVoid();
}
void replace_main(llvm::Module &M){
    using namespace llvm;
    std::cout<<"start to replace main with dd4av_main"<<std::endl;
    DD4AV_Runtime dr{M};
    //先获取初始执行函数
    auto origMain = M.getFunction("main");
    if (!origMain) return;
    //一定要先重命名 再添加我们的新函数
    origMain->setName("original_main");
    FunctionType *NewEntryType = FunctionType::get(
            Type::getInt32Ty(M.getContext()),
            {Type::getInt32Ty(M.getContext()),
             Type::getInt8PtrTy(M.getContext())->getPointerTo()},
            false
    );

    Function *NewEntry = Function::Create(
            NewEntryType,
            GlobalValue::ExternalLinkage,
            "main",  // 替换为入口函数名
            &M
    );

    // 3. 设置新入口函数属性
    NewEntry->addFnAttr(Attribute::NoUnwind);
    // 4. 创建基本块和IRBuilder
    BasicBlock *BB = BasicBlock::Create(M.getContext(), "entry", NewEntry);
    IRBuilder<> Builder(BB);
    // 5. 获取参数
    auto ArgIt = NewEntry->arg_begin();
    Value *Argc = &*ArgIt++;
    Value *Argv = &*ArgIt;
    auto CustomFunc = dr.dd4av_main;
    Builder.CreateCall(CustomFunc,{Argc,Argv});
    Builder.CreateRet(Builder.getInt32(0));
}



