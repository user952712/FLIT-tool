//
// Created by user on 2025/10/13.
//

#ifndef DD4AV_EMBED_DPORSCHEDULEMAKER_H
#define DD4AV_EMBED_DPORSCHEDULEMAKER_H


#include <queue>
#include "SharedType.h"
#include "../TaskMakerBase.h"
#include "GraphMaker.h"
class DPORScheduleMaker :public TaskMakerBase{
protected:
    void reset_child_state() override;
    bool generate_schedule(std::vector<event_it> &res) override;
    GraphMaker gm;
public:

    bool generate_graph();
    bool solve_from_graph(std::vector<event_it> &dest);

};


#endif //DD4AV_EMBED_DPORSCHEDULEMAKER_H
