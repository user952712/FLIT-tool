//
// Created by user on 2025/7/21.
//
#include "iostream"
#include "map"
#include "fstream"
#include "set"
#ifndef DD4AV_EMBED_SOURCELOADER_H
#define DD4AV_EMBED_SOURCELOADER_H

namespace sl{
    extern std::map<std::string,int> function_mes;
    template<bool is_thread>
    void load_function_mes() {
        auto pp = getenv("TEST_FUNCTION_MES_PATH");
        if (!pp){
            std::cerr<<"TEST_FUNCTION_MES_PATH not set"<<std::endl;
            exit(-1);
        }
        std::ifstream in{pp};
        std::string line;
        std::set<int> pri_set;
        while (std::getline(in,line)){
            if constexpr(is_thread){
                function_mes.emplace(line,-1);
            }else{
                auto split = line.find(':');
                if (split==std::string::npos){
                    //中断必须有优先级
                    std::cerr<<"function mes file format error"<<std::endl;
                    exit(-1);
                }
                auto  pri = std::atoi(line.substr(split+1).c_str());
                if (pri_set.find(pri)!=pri_set.end()){
                    std::cerr<<"priorities has been repeat"<<std::endl;
                    exit(-1);
                }
                function_mes.emplace(line.substr(0,split),std::atoi(line.substr(split+1).c_str()));
            }

        }
    }
}


#endif //DD4AV_EMBED_SOURCELOADER_H
