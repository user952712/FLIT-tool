//
// Created by user on 2025/6/16.
//

#include "SymbolExecute.h"
//#include<experimental/filesystem>
#include <fstream>
#include <cmath>
#include "util.h"
#include "../ExportFunction.h"

//namespace fs = std::experimental::filesystem;
void SymbolExecute::init_symbolic_module_env(const std::string &root_exe){
    set_env("SYMCC_OUTPUT_DIR",root_exe+"/output");
}



SymbolExecute::SymbolExecute(LogManager &lm) : lm(lm) {}

void SymbolExecute::solve_and_get_input(const std::vector<int> &new_skip_point,std::vector<std::pair<int, InputStruct>> &dest) {
    lm.time_begin<lg::solve_time,false>();
    for(auto sk:new_skip_point){
        dest.emplace_back();
        __solve__(sk,dest.back().second);
        if (dest.back().second.empty()){
            dest.erase(dest.end()-1);
        }else{
            lm.count<lg::input_sum>();
            dest.back().first = sk;
        }
    }
    lm.time_end<lg::solve_time>();
}







