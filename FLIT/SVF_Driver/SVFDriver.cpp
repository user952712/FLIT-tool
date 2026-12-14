//
// Created by user on 2025/9/18.
//
#include "WPA/Andersen.h"
#include "SVF-FE/PAGBuilder.h"
#include <iostream>
#include "SVF-FE/LLVMUtil.h"

using namespace llvm;
using namespace std;
using namespace SVF;
struct thread_mes;
void instrument(SVFModule* svfModule,const std::vector<thread_mes>& tm);
std::vector<thread_mes> getThreadInfo(llvm::Module &M);

int main(int argc, char **argv){

    int arg_num = 0;
    char **arg_value = new char*[argc];
    std::vector<std::string> moduleNameVec;
    SVFUtil::processArguments(argc, argv, arg_num, arg_value, moduleNameVec);
    llvm::cl::ParseCommandLineOptions(arg_num, arg_value, "Whole Program Points-to Analysis\n");
    auto m_module = LLVMModuleSet::getLLVMModuleSet()->getMainLLVMModule();
    auto res = getThreadInfo(*m_module);
    SVFModule* svfModule = LLVMModuleSet::getLLVMModuleSet()->buildSVFModule(moduleNameVec);
    auto module_set = LLVMModuleSet::getLLVMModuleSet();
    // 获取或创建插桩函数声明
    instrument(svfModule,res);
    SVF::LLVMModuleSet::releaseLLVMModuleSet();
    SVF::PAG::releasePAG();
    return 0;
}
struct thread_mes {
    int tid;
    std::string fun_name;
    int priority;
};
void instrument(SVFModule* svfModule,const std::vector<thread_mes>& tm){
    int index = 0;
    /// Build Program Assignment Graph (PAG)
    SVF::PAGBuilder builder;
    SVF::PAG *pag = builder.build(svfModule);
    auto *andersenPTA = new AndersenBase(pag);

    andersenPTA->analyze();
    auto graph = andersenPTA->getPTACallGraph();
    // 4. 查找所有的全局变量及其读写操作
    std::cout << "=== Global Variables ===" << std::endl;
    for (auto it = svfModule->global_begin(); it != svfModule->global_end(); ++it) {
        llvm::GlobalVariable *globalVar = *it;
        std::cout << "Global Variable: " << globalVar->getName().str() << std::endl;

        // 获取全局变量对应的PAG节点
        PAGNode* pagNode = pag->getPAGNode(pag->getValueNode(globalVar));
        if (!pagNode) continue;

        // 查找该全局变量的所有读写操作
        std::vector<const PAGEdge*> reads, writes;
        for (const auto& edge : pagNode->getOutEdges()) {
            if (SVFUtil::isa<LoadPE>(edge)) {
                reads.push_back(edge);
            } else if (SVFUtil::isa<StorePE>(edge)) {
                writes.push_back(edge);
            }
        }

        // 打印读操作
        std::cout << "  Read Operations: " << reads.size() << std::endl;
        for (const auto& read : reads) {
            if (auto* load = SVFUtil::dyn_cast<LoadPE>(read)) {
                auto inst = load->getInst();
                auto nc_inst = const_cast<Instruction*>(inst);
                nc_inst->setName("R"+std::to_string(index++));
            }
        }

        // 打印写操作
        std::cout << "  Write Operations: " << writes.size() << std::endl;
        for (const auto& write : writes) {
            if (const auto* store = SVFUtil::dyn_cast<StorePE>(write)) {
                auto inst = store->getInst();
                auto nc_inst = const_cast<Instruction*>(inst);
                nc_inst->setName("W"+std::to_string(index++));
            }
        }
    }
    // 5. 查找可被多个线程共享的局部变量及其读写操作
    std::cout << "=== Shared Local Variables ===" << std::endl;

    // 获取线程入口函数（需要根据实际情况调整）
    std::set<std::string> threadEntryFunctions;
    for(auto p:tm){
        threadEntryFunctions.emplace(p.fun_name);
    }
    // 收集所有线程函数
    std::set<const llvm::Function*> threadFunctions;
    for (const auto& func : *svfModule) {
        if (threadEntryFunctions.find(func->getName().str()) != threadEntryFunctions.end()) {
            threadFunctions.insert(func->getLLVMFun());
        }
    }

    // 分析每个线程函数中的局部变量
    for (const auto& threadFunc : threadFunctions) {
        std::cout << "Thread Function: " << threadFunc->getName().str() << std::endl;
        // 获取函数的PAG节点
        PAGNode* funcNode = pag->getPAGNode(pag->getValueNode(threadFunc));
        if (!funcNode) continue;
        // 查找函数中的所有局部变量
        for (const auto& bb : *threadFunc) {
            for (const auto& inst : bb) {
                if (llvm::isa<llvm::AllocaInst>(&inst)) {
                    auto localVar = &inst;
                    PAGNode* localVarNode = pag->getPAGNode(pag->getValueNode(localVar));

                    // 检查局部变量是否被多个线程共享
                    bool isShared = false;
                    for (const auto& edge : localVarNode->getOutEdges()) {
                        if (SVFUtil::isa<StorePE>(edge) || SVFUtil::isa<LoadPE>(edge)) {
                            isShared = true;
                            break;
                        }
                    }

                    if (isShared) {
                        std::cout << "  Shared Local Variable: " << localVar->getName().str() << std::endl;
                        // 查找读写操作
                        std::vector<const PAGEdge*> reads, writes;
                        for (const auto& edge : localVarNode->getOutEdges()) {
                            if (SVFUtil::isa<LoadPE>(edge)) {
                                reads.push_back(edge);
                            } else if (SVFUtil::isa<StorePE>(edge)) {
                                writes.push_back(edge);
                            }
                        }

                        // 打印读操作
                        std::cout << "    Read Operations: " << reads.size() << std::endl;
                        for (const auto& read : reads) {
                            if (const auto* load = SVFUtil::dyn_cast<LoadPE>(read)) {
                                auto it = load->getInst();
                                auto nc_inst = const_cast<Instruction*>(it);
                                nc_inst->setName("R"+std::to_string(index++));
                            }
                        }

                        // 打印写操作
                        std::cout << "    Write Operations: " << writes.size() << std::endl;
                        for (const auto& write : writes) {
                            if (const auto* store = SVFUtil::dyn_cast<StorePE>(write)) {
                                auto it = store->getInst();
                                auto nc_inst = const_cast<Instruction*>(it);
                                nc_inst->setName("R"+std::to_string(index++));
                            }
                        }
                    }
                }
            }
        }
    }
    delete andersenPTA;
}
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