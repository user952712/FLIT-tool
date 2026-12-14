#ifndef DD4AVPASS_DD4AVCONTROLLERINSERTERPASS_H
#define DD4AVPASS_DD4AVCONTROLLERINSERTERPASS_H

#include <llvm/Pass.h>
#include <map>

void replace_main(llvm::Module &M);
void make_reset_function(llvm::Module &M);
class DD4AVControllerInserterPass: public llvm::ModulePass{
public:
    static char ID;
    DD4AVControllerInserterPass() : ModulePass(ID) {

    }
    bool runOnModule(llvm::Module &F) override;
    std::map<std::string,int> mapping;
    void replace_assert_with_dd4av_assert(llvm::Module &M);
};

#endif //DD4AVPASS_DD4AVCONTROLLERINSERTERPASS_H
