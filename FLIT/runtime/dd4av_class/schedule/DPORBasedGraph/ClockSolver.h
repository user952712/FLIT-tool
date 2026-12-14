//
// Created by user on 2025/10/15.
//

#ifndef DD4AV_EMBED_CLOCKSOLVER_H
#define DD4AV_EMBED_CLOCKSOLVER_H


#include <vector>
#include "GraphMaker.h"

class ClockSolver {

public:
    bool encode_and_solve(const std::vector<event_it> &key_events, const GraphMaker::Graph &g,
                          std::vector<std::pair<event_it, int>> &clock_dest);
};


#endif //DD4AV_EMBED_CLOCKSOLVER_H
