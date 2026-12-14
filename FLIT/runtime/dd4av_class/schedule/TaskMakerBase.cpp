//
// Created by user on 2025/10/15.
//

#include "TaskMakerBase.h"
const TaskMakerBase::TaskSeed TaskMakerBase::null_ts{};
TaskMakerBase::TaskSeed TaskMakerBase::next_seed() {
    if (seeds.empty()) return null_ts;
    auto ne = seeds.front();
    seeds.pop();
    reset_child_state();
    return ne;
}

void TaskMakerBase::add_seed(const TaskMakerBase::TaskSeed &ts) {
    seeds.push(ts);
}

TestBundle TaskMakerBase::assemble_task(const TaskMakerBase::TaskSeed &old_seed, const std::vector<event_it> &changed) {
    TestBundle res{old_seed.temp};
    res.sch.exp_sch = old_seed.key_events;
    std::copy(changed.begin(),changed.end(),res.sch.exp_sch.begin());
    return res;
}

TestBundle TaskMakerBase::next_task() {
    if (curr_seed.is_null){
        curr_seed = next_seed();
        if (curr_seed.is_null){
            return {};
        }
    }
    std::vector<event_it> sch;
    while (!generate_schedule(sch)){
        curr_seed = next_seed();
        if (curr_seed.is_null){
            return {};
        }
    }
    auto tb = assemble_task(curr_seed,sch);
    return tb;
}

