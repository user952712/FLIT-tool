//
// Created by user on 2025/7/11.
//
#include <vector>
#include <solver.h>
#include "SharedType.h"
#include "expr.h"
#include "Runtime.h"
#ifndef SYMCCRUNTIME_OUTTERFUNCTION_H
#define SYMCCRUNTIME_OUTTERFUNCTION_H
extern std::map<uintptr_t, SymExpr *> g_shadow_pages;
namespace qsym{
    extern qsym::ExprBuilder *g_expr_builder;
}

extern "C"{
    extern void __set_input__(const InputStruct& input);//设定input输入
    extern void __solve__(int need_negate_skip_point,InputStruct& dest);
    void __skip_inst_schedule__(int key,int tid,int line,bool decide,bool need_solved);
    extern InputStruct & __get_input__();
    extern void _sym_finally_do();
}
extern std::map<int,std::vector<qsym::ExprRef>> solve_temps;
extern const InputStruct* inputs;
extern InputStruct input_temps;
#endif //SYMCCRUNTIME_OUTTERFUNCTION_H
