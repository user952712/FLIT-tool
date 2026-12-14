//
// Created by user on 2025/6/25.
//

#include "LogManager.h"

#include <utility>

void LogManager::log(std::ostream &out) {
    out<<"----------------------log other run message:---------------------------"<<std::endl;
    out<<"------------------------------time-------------------------------------"<<std::endl;
    for (auto& conf:log_mes) {
        if (conf.is_time){
            auto time = time_record[conf.id].time;
            std::cout<<conf.name<<":"<<time<<"s"<<std::endl;
        }
    }
    out<<"------------------------------count------------------------------------"<<std::endl;
    for (auto& conf:log_mes) {
        if (!conf.is_time){
            std::cout<<conf.name<<":"<<count_record[conf.id]<<std::endl;
        }
    }
}

LogManager::log_mest::log_mest(int id, std::string name, bool enable, bool isTime) : id(id), name(std::move(name)),
                                                                                            enable(enable),
                                                                                            is_time(isTime) {}
