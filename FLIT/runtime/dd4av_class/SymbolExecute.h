//
// Created by user on 2025/6/16.
//

#ifndef DD4AVCPP_SYMBOLEXECUTE_H
#define DD4AVCPP_SYMBOLEXECUTE_H


#include <string>
#include <vector>
#include <queue>
#include "Z3Handler.h"
#include "LogManager.h"

class SymbolExecute {
public:
    explicit SymbolExecute(LogManager &lm);

    LogManager& lm;
    void init_symbolic_module_env(const std::string &exe_path);
    void solve_and_get_input(const std::vector<int>& find_skip,std::vector<std::pair<int,InputStruct>>&dest);
//    void clean_constraint_dir();
};


#endif //DD4AVCPP_SYMBOLEXECUTE_H
