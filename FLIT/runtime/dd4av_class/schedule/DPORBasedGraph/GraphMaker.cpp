//
// Created by user on 2025/10/15.
//

#include <cassert>
#include "GraphMaker.h"

const GraphMaker::Graph &GraphMaker::get_graph() const {
    return curr_graph;
}

void GraphMaker::reset_state(const std::vector<event_it> &changed_events) {
    //跟据新的关键点，重置缓存

    //反向
    enqueue.clear();
    B.clear();
    address_map.clear();
    curr_graph.rfs.clear();
    curr_graph.pos.clear();
    int index = 0;
    std::vector<event_it> temp;
    for (auto& e:changed_events) {
        if (e->type!=event_t::R&&e->type!=event_t::W){
            continue;
        }
        temp.emplace_back(e);
        curr_graph.pos[e->tid].emplace_back(e);
        events_index[e] = index++;
        auto& ws = address_map[e->address].ws;
        if (ws.empty()){
            ws.emplace_back(nullptr);
        }
    }
    dequeue.clear();
    dequeue.insert(dequeue.end(),temp.crbegin(),temp.crend());
}
bool GraphMaker::is_po(const event_it& e1, const event_it& e2) {
    if (!e1){
        return true;
    }else if(!e2){
        return false;
    }
    return e1->tid==e2->tid&&events_index[e1]<events_index[e2];
}
bool GraphMaker::backtrace(){
    while (true){
        if (enqueue.empty()){
            return false;
        }
        auto a = enqueue.back();
        if (a->type==event_t::R){
            auto& ws = address_map[a->address].ws;
            auto old_w_index = std::find(ws.begin(), ws.end(),curr_graph.rfs[a]);
            if (old_w_index!=ws.begin()){
                curr_graph.rfs[a] = *(--old_w_index);
                continue;
            }
        }else if(a->type==event_t::W){
            auto b_index = std::find(enqueue.begin(), enqueue.end(),B[a]);
            b_index--;
            auto re = enqueue.begin();
            --re;
            while (b_index!=re){
                if ((*b_index)->address==a->address&&(*b_index)->type==event_t::R&&
                    !is_po(*b_index,a)
                ){
                    auto it = curr_graph.rfs.find((*b_index));
                    assert(it!=curr_graph.rfs.end());
                    if (it->second!=a){
                        B[a] = *b_index;
                        //!!todo
                    }
                }
            }
        }
    }
}

bool GraphMaker::next_graph() {
    while (true){
        if(!mc->is_consistent(curr_graph)){
            if(!backtrace()){
                return false;
            }
            continue;
        }
        if(dequeue.empty()){
            if (dirty){
                dirty = false;
                if(!backtrace()){
                    return false;
                }
                continue;
            }else{
                dirty = true;
                return true;
            }
        }
        auto a = dequeue.back();
        dequeue.pop_back();
        enqueue.push_back(a);
        if(a->type==event_t::R){
            auto& add_ws = address_map[a->address].ws;
            curr_graph.rfs[a] = add_ws.back();
            address_map[a->address].rs.emplace_back(a);
        }else if (a->type==event_t::W){
            B[a] = a;
            address_map[a->address].ws.emplace_back(a);
        }
    }
}

GraphMaker::GraphMaker() {}
