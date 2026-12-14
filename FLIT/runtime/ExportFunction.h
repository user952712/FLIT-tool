//
// Created by user on 2025/7/9.
//

#ifndef DD4AVPASS_EXPORTFUNCTION_H
#define DD4AVPASS_EXPORTFUNCTION_H

#include "../shared_type/SharedType.h"
extern "C"{
    extern void __execute_schedule__(const Schedule &sch,RunMes &dest);
    extern void __set_input__(const InputStruct& input);//设定input输入
    extern void __solve__(int need_negate_skip_point,InputStruct& dest);
    extern void __reset_global_var__();
    extern bool open_prefix_input_ignore;
    extern void __custom_init__();
    extern void _sym_finally_do();
    extern void __execute_schedule_random__(RunMes& dest);
    extern bool is_interrupt;
    event_it __get_cache_event__(int key);
}
#endif //DD4AVPASS_EXPORTFUNCTION_H
