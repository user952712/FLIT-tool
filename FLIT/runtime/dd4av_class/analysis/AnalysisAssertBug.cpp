//
// Created by user on 2025/6/23.
//

#include <iostream>
#include "AnalysisAssertBug.h"
#include "sstream"
#include "util.h"

void AnalysisAssertBug::analysis(const RunMes& rm) {
    if(rm.dump_mes&&rm.dump_mes->dump_reason==dump_mest::ASSERT){
        std::ostringstream out;
        out<<"schedule:{";
        for (auto& lb:rm.act_sch) {
            out<<lb->line<<",";
        }
        out<<"}"<<std::endl;
        out<<"input:"<<std::endl;
        prints_input_stream(rm.act_input,out);
        out<<std::endl<<"assert fail"<<std::endl;
        dump_mes[rm.dump_mes->dump_line] .emplace_back(out.str());
    }
}

void AnalysisAssertBug::output(std::ostream &o) {
    o<<"-------------------------assert bug-------------------------------------------------"<<std::endl;
    for (auto&s:dump_mes) {
        o<<"in line:"<<s.first<<" assert fail due bellow reason:"<<std::endl;
        for (auto& r:s.second) {
            o<<r<<std::endl;
        }
    }
    o<<"find assert bug num:"<<dump_mes.size()<<std::endl;
}
