//
// Created by user on 2025/6/25.
//

#ifndef DD4AVCPP_LOGMANAGER_H
#define DD4AVCPP_LOGMANAGER_H

#include <ctime>
#include "iostream"
#include "vector"
#include "chrono"
namespace lg{
    struct all_time{
        constexpr static int id=0;
        constexpr static char name []= "all_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct all_execute_time{
        constexpr static int id=1;
        constexpr static char name []= "all_execute_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct all_schedule_make_time{
        constexpr static int id=2;
        constexpr static char name []= "all_schedule_make_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct all_analysis_time{
        constexpr static int id=3;
        constexpr static char name []= "all_analysis_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct solve_time{
        constexpr static int id=4;
        constexpr static char name []= "solve_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct get_key_point{
        constexpr static int id=5;
        constexpr static char name []= "get_key_point_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct complement_schedule{
        constexpr static int id=6;
        constexpr static char name []= "complement_schedule_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct check_and_save{
        constexpr static int id=7;
        constexpr static char name []= "check_and_save_time";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct check_new_path_and_get_prefix{
        constexpr static int id=8;
        constexpr static char name []= "check_new_path_and_get_prefix";
        constexpr static bool enable = true;
        constexpr static bool is_time = true;
    };
    struct input_sum{
        constexpr static int id=0;
        constexpr static char name []= "input_sum";
        constexpr static bool enable = true;
        constexpr static bool is_time = false;
    };
    struct schedule_sum{
        constexpr static int id=1;
        constexpr static char name []= "schedule_sum";
        constexpr static bool enable = true;
        constexpr static bool is_time = false;
    };
    struct execute_sum{
        constexpr static int id=2;
        constexpr static char name []= "execute_sum";
        constexpr static bool enable = true;
        constexpr static bool is_time = false;
    };
}

template <class config>
concept Config = requires {
    config::id;
    config::name;
    config::enable;
    config::is_time;
};
class LogManager {
private:
    struct log_mest{
        int id;
        std::string name;
        bool enable;
        bool is_time;

        log_mest(int id, std::string name, bool enable, bool isTime);
    };
    std::vector<log_mest>  log_mes;
    using Time_t = decltype(std::chrono::steady_clock::now());
    struct time_recordt{
        Time_t temp;
        double  time= 0;
    };
    std::vector<time_recordt> time_record;
    std::vector<unsigned> count_record;
public:
    LogManager(){
        reg_log_mes<lg::all_time>();
        reg_log_mes<lg::all_execute_time>();
        reg_log_mes<lg::all_schedule_make_time>();
        reg_log_mes<lg::all_analysis_time>();
        reg_log_mes<lg::solve_time>();
        reg_log_mes<lg::get_key_point>();
        reg_log_mes<lg::input_sum>();
        reg_log_mes<lg::schedule_sum>();
        reg_log_mes<lg::execute_sum>();
        reg_log_mes<lg::complement_schedule>();
        reg_log_mes<lg::check_and_save>();
        reg_log_mes<lg::check_new_path_and_get_prefix>();
    }
    template<Config config>
    inline void reg_log_mes(){
        if constexpr (!config::enable) return;
        log_mes.emplace_back(config::id,config::name,config::enable,config::is_time);
        if constexpr (config::is_time){
            time_record.resize(config::id+1);
        }else{
            count_record.resize(config::id+1,0);
        }
    }
    template<Config config,bool reset = true>
    inline void time_begin(){
        if constexpr (!config::enable) return;
        auto time  = std::chrono::steady_clock::now(); // 使用单调时钟;
        time_record[config::id].temp = time;
        if constexpr (reset){
            time_record[config::id].time = 0;
        }
    }
    template<Config config>
    inline void time_end(){
        if constexpr (!config::enable) return;
        auto time  = std::chrono::steady_clock::now();
        std::chrono::duration<double> dur = time - time_record[config::id].temp;
        time_record[config::id].time = dur.count() + time_record[config::id].time;
    }
    template<Config config>
    inline void count(int num = 1) {
        if constexpr (!config::enable) return;
        count_record[config::id]+=num;
    }
    void log(std::ostream& out);
    template<Config config>
    inline double get_time(){
        static_assert(config::is_time);
        return time_record[config::id].time;
    }
};


#endif //DD4AVCPP_LOGMANAGER_H
