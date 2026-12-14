//
// Created by user on 2025/6/30.
//

#include <vector>
#include "Z3Handler.h"
#include "z3++.h"
#include "sstream"
unsigned translate_name_to_index(const std::string &name){
    assert(name[0]=='k'&&name[1]=='!');
    std::string temp;
    for (int i = 2; i < name.size(); i+=2) {
        temp+= name[i];
    }
    return std::stoul(temp);
}
void Z3Handler::getConcreteValues(const std::vector<uint8_t>& inputs,InputStruct& dest){
    assert(0);
    // TODO: change from real input
    z3::model m = s.get_model();
    unsigned num_constants = m.num_consts();
//!!    dest = inputs;
    for (unsigned i = 0; i < num_constants; i++) {
        z3::func_decl decl = m.get_const_decl(i);
        z3::expr e = m.get_const_interp(decl);
        z3::symbol name = decl.name();
        auto index = translate_name_to_index(name.str());
        int value = e.get_numeral_int();
//!!        dest[index] = (uint8_t)value;
    }
//!!    debugger<<"values:[";
//!!    for (auto& c:dest) {
//!!        debugger<<(unsigned)c<<",";
//!!    }
//!!    debugger<<"]"<<std::endl;
}
void Z3Handler::save_values(const std::vector<uint8_t>& inputs,InputStruct& dest) {
    getConcreteValues(inputs,dest);
    num_generated++;
    s.reset();
}

void Z3Handler::solve(const std::string&solver_state,const std::vector<uint8_t>&inputs,InputStruct& dest) {
    s.from_string(solver_state.c_str());
    if (s.check()==z3::sat){
        debugger<<"solve sat and save"<<std::endl;
        save_values(inputs,dest);
    }else {
        debugger<<"solve unsat"<<std::endl;
        s.reset();
    }
}

void Z3Handler::setOutDir(const std::string &outDir) {
    out_dir = outDir;
}