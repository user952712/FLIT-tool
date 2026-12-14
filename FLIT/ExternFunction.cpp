//
// Created by user on 2025/7/8.
//
#include "ExternFunction.h"
#include "llvm/IR/IRBuilder.h"
template <typename... ArgsTy>
DD4AVFunction import_fun(llvm::Module &M, llvm::StringRef name, llvm::Type *ret,
                         ArgsTy... args) {
return M.getOrInsertFunction(name, ret, args...);
}
DD4AV_Runtime::DD4AV_Runtime(llvm::Module &M) {
    llvm::IRBuilder<> IRB(M.getContext());
    auto *voidT = IRB.getVoidTy();
    auto int32 = IRB.getInt32Ty();
    auto point = llvm::Type::getInt8PtrTy(M.getContext())->getPointerTo();
    dd4av_main = import_fun(M, "__dd4av_main__", voidT,int32,point);
}

