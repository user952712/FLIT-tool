//
// Created by user on 2025/8/22.
//

#ifndef DD4AV_EMBED_NOSSGRUN_H
#define DD4AV_EMBED_NOSSGRUN_H
#include "queue"
#include "memory"
#include "SourceManager.h"
#include "OptionParser.h"
#include "Z3Handler.h"
#include "SymbolExecute.h"
#include "LogManager.h"
#include "Type.h"
#include "schedule/ScheduleMaker.h"
#include "SharedType.h"
#include "util.h"
#include "analysis/AnalysisBase.h"

class NoSSGRun {
private:
    OptionParser& op;
    SymbolExecute se;
    ScheduleMaker<int> sm;
    LogManager lm;
    RedundantScheduleGeneratationFilter rsf;
    std::vector<std::shared_ptr<AnalysisBase>> abs;
    RedundantScheduleGeneratationFilter rf;
    int thread_num{};
    SourceManager source;
    long double time_limit;

public:
    explicit NoSSGRun(OptionParser &op);
    void execute();
    void output_analysis_mes();
    void init();
    void execute_random(RunMes &rm);

    void analysis_execute_res(const RunMes &rm);

    void execute_test_bundle(const TestBundle &tb,RunMes &rm);

    void get_new_skip_point(const std::map<int, bool> &exp_skip, const Skip_Mest &act_skip, std::vector<int> &dest);
    void get_exp_skip(int neg_point, const std::vector<int> &new_skip, const Skip_Mest &run_mes,
                      const std::map<int, bool> &old_exp, std::map<int, bool> &dest);
};


#endif //DD4AV_EMBED_NOSSGRUN_H
