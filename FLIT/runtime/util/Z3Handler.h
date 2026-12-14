//
// Created by user on 2025/6/30.
//

#ifndef DD4AVCPP_Z3HANDLER_H
#define DD4AVCPP_Z3HANDLER_H

#include <z3++.h>
#include <vector>
#include "string"
#include "SharedType.h"

class Z3Handler {
private:
    z3::context c;
    z3::solver s;
    std::string out_dir;
    unsigned num_generated = 0;
public:
    void setOutDir(const std::string &outDir);
    void solve(const std::string&solver_state,const std::vector<uint8_t>&inputs,InputStruct& dest);
    Z3Handler():c(),s{c,"QF_BV"}{

    }
private:
    void save_values(const std::vector<uint8_t>& inputs,InputStruct& dest);
    void getConcreteValues(const std::vector<uint8_t>& inputs,InputStruct& dest);
};


#endif //DD4AVCPP_Z3HANDLER_H
