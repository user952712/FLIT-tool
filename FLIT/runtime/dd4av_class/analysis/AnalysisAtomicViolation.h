//
// Created by user on 2025/6/23.
//

#ifndef DD4AVCPP_ANALYSISATOMICVIOLATION_H
#define DD4AVCPP_ANALYSISATOMICVIOLATION_H
#include "Type.h"
#include "set"
#include "AnalysisBase.h"
#include "map"

class AnalysisAtomicViolation: public AnalysisBase{
private:
    struct av_mest{
        std::vector<Store_Input_t> input_file;
        std::vector<std::vector<int>> sch;
    };
    struct av_loc{
        event_it e1;event_it e2;event_it e3;
        bool operator<(const av_loc &other) const{
            return e1->key<other.e1->key||(e1->key==other.e1->key&&(e2->key<other.e2->key||(e2->key==other.e2->key&&e3->key<other.e3->key)));
        }
    };
    std::map<av_loc,av_mest> av_mes;
    std::set<std::tuple<event_t::Type_t ,event_t::Type_t,event_t::Type_t>> patterns
            ={
                    {event_t::R,event_t::W,event_t::R},
                    {event_t::R,event_t::W,event_t::W},
                    {event_t::W, event_t::W, event_t::R},
                    {event_t::W, event_t::R, event_t::W}
            };
public:
    AnalysisAtomicViolation() = default;

    void analysis(const RunMes& rm)override;
    void output(std::ostream&)override;
};


#endif //DD4AVCPP_ANALYSISATOMICVIOLATION_H
