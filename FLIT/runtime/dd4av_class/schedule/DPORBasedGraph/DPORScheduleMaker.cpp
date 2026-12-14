//
// Created by user on 2025/10/13.
//

#include <cassert>
#include "DPORScheduleMaker.h"
#include "ClockSolver.h"

bool DPORScheduleMaker::generate_schedule(std::vector<event_it> &res) {
    while (true){
        if(!generate_graph()){
            return false;
        }
        if (solve_from_graph(res)){
            return true;
        }
    }
}
/**
 * todo
 * */
bool DPORScheduleMaker::generate_graph() {
    return gm.next_graph();
}
/**
 * todo
 * */
bool DPORScheduleMaker::solve_from_graph(std::vector<event_it> &dest) {
    auto& g = gm.get_graph();
    ClockSolver cs;
    std::vector<std::pair<event_it,int>> clocks;
    if(!cs.encode_and_solve(curr_seed.key_events,g,clocks)) return false;
    using it = decltype(*clocks.cbegin());
    std::sort(clocks.begin(),clocks.end(),[](it i1,it i2)->bool{
        return i1.second < i2.second;
    });
    for(auto &p:clocks){
        dest.push_back(p.first);
    }
    return true;
}


void DPORScheduleMaker::reset_child_state() {
    gm.reset_state({curr_seed.key_events.begin()+curr_seed.changeRange.first,
                    curr_seed.key_events.begin()+curr_seed.changeRange.second});
}
