//
// Created by user on 2025/10/15.
//

#ifndef DD4AV_EMBED_GRAPHMAKER_H
#define DD4AV_EMBED_GRAPHMAKER_H
#include "MemoryModelCheckerBase.h"
#include <queue>
#include "SharedType.h"
#include "../TaskMakerBase.h"
class GraphMaker {
    //内存模型
    std::shared_ptr<MemoryModelCheckerBase> mc;

    //全局属性:
    std::vector<event_it> dequeue;
    std::vector<event_it> enqueue;
    
    std::map<event_it,int> events_index;

    std::map<event_it,event_it> B;
    struct address_union{
        std::list<event_it> rs;
        std::list<event_it> ws;
    };
    std::map<uint64_t ,address_union> address_map;

    //
    bool dirty = false;
public:
    struct Graph{
        std::map<int,std::vector<event_it>> pos;
        std::map<event_it,event_it> rfs;
    };
private:
    Graph curr_graph;
private:
    bool is_po(event_it const &e1, event_it const &e2);
public:
    /**
     * 将问题进行分解  图的构建仅仅考虑需要改变的部分
     * */
    void reset_state(const std::vector<event_it>& changed_events);
    [[nodiscard]] const Graph& get_graph() const;
    bool next_graph();

    GraphMaker();

    bool backtrace();
};


#endif //DD4AV_EMBED_GRAPHMAKER_H
