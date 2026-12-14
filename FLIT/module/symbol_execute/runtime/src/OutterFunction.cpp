//
// Created by user on 2025/7/11.
//
#include "OutterFunction.h"
#include "iostream"
#include "Runtime.h"
std::map<int,std::vector<qsym::ExprRef>> solve_temps;
InputStruct input_temps;
const InputStruct* inputs;
bool has_solved = false;

void __reset_symbol_module__();

void __set_input__(const InputStruct &input) {
    DEBUG("__set_input__");
    solve_temps.clear();
    input_temps.clear();
    if(has_solved){
        auto size = Z3_get_estimated_alloc_size();
        if((long double)size/1024.0/1024.0>=10){
            reset_solver();
        }else{
            __reset_symbol_module__();
        }
        has_solved = false;
    }else{
        __reset_symbol_module__();
    }
    inputs = &input;
    DEBUG("set_input_success");
}

void getConcreteValues(qsym::Solver* g_solver,InputStruct & olds,InputStruct& dest){
    // TODO: change from real input
    z3::model m = g_solver->getModel();
    unsigned num_constants = m.num_consts();
    dest = olds;
    for (unsigned i = 0; i < num_constants; i++) {
        z3::func_decl decl = m.get_const_decl(i);
        z3::expr e = m.get_const_interp(decl);
        z3::symbol name = decl.name();
        if (name.kind() == Z3_INT_SYMBOL) {
            int value = e.get_numeral_int();
            debugger2<<"update value:"<<(int)(dest[name.to_int()])<<" to "<<value<<std::endl;
            dest[name.to_int()] = value;
        }
    }
}
void __solve__(int need_negate_skip_point,InputStruct& dest) {
    using namespace qsym;
    g_solver->reset();
    auto i = solve_temps.find(need_negate_skip_point);
    assert(i!=solve_temps.end());
    for(auto& expr:i->second){
        g_solver->add(expr->toZ3Expr());
    }
    auto res = g_solver->check();
    if (res==z3::sat){
//        debugger<<g_solver->getSolver()<<std::endl;
        getConcreteValues(g_solver,input_temps,dest);
    }else{
        debugger<<"unsat solve!!!"<<std::endl;
//        debugger<<g_solver->getSolver()<<std::endl;
    }
    has_solved = true;
}
InputStruct & __get_input__(){
    return input_temps;
}




