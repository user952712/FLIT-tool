//
// Created by user on 2025/10/16.
//

#ifndef DD4AV_EMBED_SCMEMORYMODELCHECKER_H
#define DD4AV_EMBED_SCMEMORYMODELCHECKER_H
#include "MemoryModelCheckerBase.h"

class SCMemoryModelChecker :public MemoryModelCheckerBase{
public:
    bool is_consistent(const GraphMaker::Graph &g) override;
};


#endif //DD4AV_EMBED_SCMEMORYMODELCHECKER_H
