//
// Created by user on 2025/6/23.
//

#ifndef DD4AVCPP_ANALYSISBASE_H
#define DD4AVCPP_ANALYSISBASE_H

#include "Type.h"
#include "../../../shared_type/SharedType.h"
class AnalysisBase {
public:
    virtual void analysis(const RunMes& rm) = 0;
    virtual void output(std::ostream&) = 0;
};


#endif //DD4AVCPP_ANALYSISBASE_H
