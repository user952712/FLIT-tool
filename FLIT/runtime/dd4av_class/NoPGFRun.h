//
// Created by user on 2025/8/22.
//

#ifndef DD4AV_EMBED_NOPGFRUN_H
#define DD4AV_EMBED_NOPGFRUN_H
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
#include "FileCache.h"

class NoPGFRun {
private:
    long double time_limit;
    int period_limit;
    OptionParser& op;
    SymbolExecute se;
    ScheduleMaker<int> sm;
    LogManager lm;
    RedundantScheduleGeneratationFilter rf;
    std::vector<std::shared_ptr<AnalysisBase>> abs;
    double execute_time = 0;
    int thread_num{};
    SourceManager source;
    std::vector<event_it> key_prefix;
    std::map<int,std::vector<event_it>> key_region;
    struct CheckRes{
        enum State_t{
            RIGHT,WRONG,REDUNDANCE
        }state;
        int diff_point = -1;
    };
    // FileCache fc;
public:
    explicit NoPGFRun(OptionParser &op);
    void execute();
    void analysis_execute_res(const RunMes& rm);
    void iterator_execute(TestBundle &tb,std::queue<TestBundle>& tasks);
    void execute_test_bundles(const TestBundle &tb,RunMes &res);
    void schedule_generation(const std::vector<event_it> &prefix,int limit,
                             const std::vector<event_it> & act_sch,std::vector<Schedule>& dest
    );
    void output_analysis_mes();
    bool p_schedule_generation(const std::vector<event_it> &prefix, int p, const std::vector<event_it>& es, std::vector<Schedule>& dest);
    void init();

    void get_init_schedule(const RunMes& rm,Schedule& dest);

    bool check_new_path_and_get_prefix(const std::vector<event_it>& act_sch,const std::vector<event_it>& exp_sch,bool preserve_prefix,std::vector<event_it>& dest);


    void get_key_point(const std::vector<event_it>& sch,std::vector<event_it>& dest_noskip);

    void complement_schedule(const std::vector<event_it> &all, const std::vector<event_it> &key_points,
                             std::vector<event_it> &dest);

    void add_task(const TestBundle &tb, std::queue<TestBundle> &tasks);

    void get_key_point(const std::vector<event_it> &sch, int last_diff_point, std::vector<event_it> &dest_noskip);

    CheckRes check_act_skip(const std::map<int, bool> &exp_skip, const Skip_Mest &act_skip, std::set<int> weak_point);

    void get_new_skip_point(const std::map<int, bool> &exp_skip, const Skip_Mest &act_skip, std::vector<int> &dest);

    void get_new_skip_point(const std::map<int, bool> &exp_skip, const Skip_Mest &act_skip, int diff_point,
                            std::vector<int> &dest);

    void get_exp_skip(int neg_point, const std::vector<int> &new_skip, const Skip_Mest &run_mes,
                      const std::map<int, bool> &old_exp, std::map<int, bool> &dest);

    // void serialize(std::queue<TestBundle> &tasks);
    //
    // void deserialize(std::queue<TestBundle> &tasks);
};


#endif //DD4AV_EMBED_NOPGFRUN_H
