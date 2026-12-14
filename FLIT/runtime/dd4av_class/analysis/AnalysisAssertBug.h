//
// Created by user on 2025/6/23.
//

#ifndef DD4AVCPP_ANALYSISASSERTBUG_H
#define DD4AVCPP_ANALYSISASSERTBUG_H


#include "Type.h"
#include "AnalysisBase.h"
class AnalysisAssertBug:public AnalysisBase {
private:
    std::map<int,std::vector<std::string>>  dump_mes;
public:
    void analysis(const RunMes& rm)override;
    void output(std::ostream&) override;
};


#endif //DD4AVCPP_ANALYSISASSERTBUG_H
