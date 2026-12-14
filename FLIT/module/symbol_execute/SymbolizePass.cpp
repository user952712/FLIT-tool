//
// Created by user on 2025/6/10.
//

#include "SymbolizePass.h"
// This file is part of SymCC.
//
// SymCC is free software: you can redistribute it and/or modify it under the
// terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// SymCC is distributed in the hope that it will be useful, but WITHOUT ANY
// WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
// A PARTICULAR PURPOSE. See the GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License along with
// SymCC. If not, see <https://www.gnu.org/licenses/>.

#include "SymbolizePass.h"

#include <llvm/ADT/SmallVector.h>
#include <llvm/CodeGen/IntrinsicLowering.h>
#include <llvm/CodeGen/TargetLowering.h>
#include <llvm/CodeGen/TargetSubtargetInfo.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/Target/TargetOptions.h>
#include <llvm/Transforms/Utils/ModuleUtils.h>

#if LLVM_VERSION_MAJOR < 14
#include <llvm/Support/TargetRegistry.h>
#include <iostream>
#include <fstream>

#else
#include <llvm/MC/TargetRegistry.h>
#endif

#include "Runtime.h"
#include "Symbolizer.h"
#include "SourceLoader.h"

using namespace llvm;

#ifndef NDEBUG
#define DEBUG(X)                                                               \
  do {                                                                         \
    X;                                                                         \
  } while (false)
#else
#define DEBUG(X) ((void)0)
#endif

char SymbolizePass::ID = 1;
int key_index = 0;
int input_index = 0;
std::map<std::string,int> mapping;
namespace {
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
    static constexpr char kSymCtorName[] = "__sym_ctor";
    bool instrumentModule(Module &M) {
        DEBUG(errs() << "Symbolizer module instrumentation\n");
        // Redirect calls to external functions to the corresponding wrappers and
        // rename internal functions.
        for (auto &function : M.functions()) {
            auto name = function.getName();
            if (isInterceptedFunction(function))
                function.setName(name + "_symbolized");
        }
        // Insert a constructor that initializes the runtime and any globals.
        Function *ctor;
        std::tie(ctor, std::ignore) = createSanitizerCtorAndInitFunctions(
                M, kSymCtorName, "_sym_initialize", {}, {});
        appendToGlobalCtors(M, ctor, 0);
        return true;
    }

    bool canLower(const CallInst *CI) {
        const Function *Callee = CI->getCalledFunction();
        if (!Callee)
            return false;

        switch (Callee->getIntrinsicID()) {
            case Intrinsic::expect:
            case Intrinsic::ctpop:
            case Intrinsic::ctlz:
            case Intrinsic::cttz:
            case Intrinsic::prefetch:
            case Intrinsic::pcmarker:
            case Intrinsic::dbg_declare:
            case Intrinsic::dbg_label:
            case Intrinsic::annotation:
            case Intrinsic::ptr_annotation:
            case Intrinsic::assume:
#if LLVM_VERSION_MAJOR > 11
                case Intrinsic::experimental_noalias_scope_decl:
#endif
            case Intrinsic::var_annotation:
            case Intrinsic::sqrt:
            case Intrinsic::log:
            case Intrinsic::log2:
            case Intrinsic::log10:
            case Intrinsic::exp:
            case Intrinsic::exp2:
            case Intrinsic::pow:
            case Intrinsic::sin:
            case Intrinsic::cos:
            case Intrinsic::floor:
            case Intrinsic::ceil:
            case Intrinsic::trunc:
            case Intrinsic::round:
#if LLVM_VERSION_MAJOR > 10
                case Intrinsic::roundeven:
#endif
            case Intrinsic::copysign:
#if LLVM_VERSION_MAJOR < 16
            case Intrinsic::flt_rounds:
#else
                case Intrinsic::get_rounding:
#endif
            case Intrinsic::invariant_start:
            case Intrinsic::lifetime_start:
            case Intrinsic::invariant_end:
            case Intrinsic::lifetime_end:
                return true;
            default:
                return false;
        }

        llvm_unreachable("Control cannot reach here");
    }

    void liftInlineAssembly(CallInst *CI) {
        // TODO When we don't have to worry about the old pass manager anymore, move
        // the initialization to the pass constructor. (Currently there are two
        // passes, but only if we're on a recent enough LLVM...)

        Function *F = CI->getFunction();
        Module *M = F->getParent();
        auto triple = M->getTargetTriple();

        std::string error;
        auto target = TargetRegistry::lookupTarget(triple, error);
        if (!target) {
            errs() << "Warning: can't get target info to lift inline assembly\n";
            return;
        }

        auto cpu = F->getFnAttribute("target-cpu").getValueAsString();
        auto features = F->getFnAttribute("target-features").getValueAsString();

        std::unique_ptr<TargetMachine> TM(
                target->createTargetMachine(triple, cpu, features, TargetOptions(), {}));
        auto subTarget = TM->getSubtargetImpl(*F);
        if (subTarget == nullptr)
            return;

        auto targetLowering = subTarget->getTargetLowering();
        if (targetLowering == nullptr)
            return;

        targetLowering->ExpandInlineAsm(CI);
    }

    bool instrumentFunction(Function &F) {
        auto functionName = F.getName();
        if (functionName == kSymCtorName)
            return false;
        if(mapping.find(F.getName().str())==mapping.end()&&F.getName()!="__custom_init__"){
            std::cout<<"ignore fun"<<std::endl;
            return false;
        }
        DEBUG(errs() << "Symbolizing function ");
        DEBUG(errs().write_escaped(functionName) << '\n');

        SmallVector<Instruction *, 0> allInstructions;
        allInstructions.reserve(F.getInstructionCount());
        for (auto &I : instructions(F))
            allInstructions.push_back(&I);

        IntrinsicLowering IL(F.getParent()->getDataLayout());
        for (auto *I : allInstructions) {
            if (auto *CI = dyn_cast<CallInst>(I)) {
                if (canLower(CI)) {
                    IL.LowerIntrinsicCall(CI);
                } else if (isa<InlineAsm>(CI->getCalledOperand())) {
                    liftInlineAssembly(CI);
                }
            }
        }

        allInstructions.clear();
        for (auto &I : instructions(F))
            allInstructions.push_back(&I);

        Symbolizer symbolizer(*F.getParent(),key_index,mapping);
        symbolizer.symbolizeFunctionArguments(F);

        for (auto &basicBlock : F)
            symbolizer.insertBasicBlockNotification(basicBlock);

        for (auto *instPtr : allInstructions)
            symbolizer.visit(instPtr);

        symbolizer.finalizePHINodes();
        symbolizer.shortCircuitExpressionUses();

        // DEBUG(errs() << F << '\n');
        assert(!verifyFunction(F, &errs()) &&
               "SymbolizePass produced invalid bitcode");

        return true;
    }

} // namespace

bool SymbolizePass::doInitialization(Module &M) {
    return instrumentModule(M);
}
void replaceCall(CallInst *oldCall, FunctionCallee newFunc) {
    IRBuilder<> builder(oldCall);

    // 准备新函数的参数
    SmallVector<Value *, 8> newArgs;

    // 示例：添加额外参数或调整参数顺序
    // 这里假设新函数比原函数多一个整数参数
    newArgs.push_back(ConstantInt::get(Type::getInt32Ty(oldCall->getContext()), input_index++));

    // 添加原函数的所有参数
    for (auto &arg : oldCall->args()) {
        newArgs.push_back(arg);
    }

    // 创建新调用
    CallInst *newCall = builder.CreateCall(newFunc, newArgs);
    // 处理返回值（如果有）
    if (!oldCall->getType()->isVoidTy()) {
        oldCall->replaceAllUsesWith(newCall);
    }

    // 删除旧调用
    oldCall->eraseFromParent();
}

bool SymbolizePass::runOnFunction(Function &F) {
    if(mapping.empty()){
        auto& M = *F.getParent();
        auto infos = getThreadInfo(M);
        std::cout<<"getThreadInfo:"<<std::endl;
        for(auto& info:infos){
            std::cout<<info.fun_name<<":"<<info.tid<<std::endl;
            mapping[info.fun_name] = info.tid;
        }
        // 获取原函数和新函数
        Function *oldFunc = M.getFunction("getchar_symbolized");
        if(oldFunc){
            //getchar_symbolized_fixed
            auto newFunc = M.getOrInsertFunction(
                    "getchar_symbolized_fixed",
                    oldFunc->getReturnType(),
                    Type::getInt32Ty(M.getContext())
            );
            if (!oldFunc || !newFunc) {
                errs() << "找不到需要替换的函数\n";
                return false;
            }
            // 遍历所有使用原函数的地方
            SmallVector<CallInst*, 8> callsToReplace;
            for (auto user : oldFunc->users()) {
                if (auto *call = dyn_cast<CallInst>(user)) {
                    // 处理可能的bitcast转换
                    if (call->getCalledOperand()->stripPointerCasts() == oldFunc) {
                        callsToReplace.push_back(call);
                    }
                }
                // 还可以处理InvokeInst等其他调用指令
            }

            // 然后统一替换
            for (auto call : callsToReplace) {
                replaceCall(call, newFunc);
            }
        }
    }
    return instrumentFunction(F);
}

SymbolizePass::~SymbolizePass() {
    std::cout<<"key_index"<<key_index<<std::endl;
    std::ofstream out{"key_index"};
    out<<key_index;
}

SymbolizePass::SymbolizePass(): FunctionPass(ID){

}

#if LLVM_VERSION_MAJOR >= 13

PreservedAnalyses SymbolizePass::run(Function &F, FunctionAnalysisManager &) {
  return instrumentFunction(F) ? PreservedAnalyses::none()
                               : PreservedAnalyses::all();
}

PreservedAnalyses SymbolizePass::run(Module &M, ModuleAnalysisManager &) {
  return instrumentModule(M) ? PreservedAnalyses::none()
                             : PreservedAnalyses::all();
}

#endif