//
// Created by user on 2025/10/16.
//

#ifndef DD4AV_EMBED_MEMORYMODELCHECKERBASE_H
#define DD4AV_EMBED_MEMORYMODELCHECKERBASE_H
#include "GraphMaker.h"

class MemoryModelCheckerBase {
public:
    virtual bool is_consistent(const GraphMaker::Graph& g) = 0;
};


#endif //DD4AV_EMBED_MEMORYMODELCHECKERBASE_H
