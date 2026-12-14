//
// Created by user on 2025/10/15.
//

#ifndef DD4AV_EMBED_TASKMAKERBASE_H
#define DD4AV_EMBED_TASKMAKERBASE_H
#include "Type.h"
#include "queue"
//所有调度生成器的父类
class TaskMakerBase {
public:
    /**
     * temp :任务模板，应该保证除去调度其他内容都保证正确
     * all_events :所有事件
     * changeRange :调度中可变动的范围
     * */
    struct TaskSeed{
        TestBundle temp;
        std::vector<event_it> key_events;
        std::pair<int,int> changeRange;
        bool is_null = false;
    };
    static const TaskSeed null_ts;
private:
    std::queue<TaskSeed> seeds;
    /**
     * old_seed 先前的种子
     * changed :修改后的changeRange部分调度
     * */
    TestBundle assemble_task(const TaskSeed& old_seed,const std::vector<event_it>& changed);
    TaskSeed next_seed();
protected:
    TaskSeed curr_seed;
    /**
     * 子类需要实现该方法
     * */
    virtual bool generate_schedule(std::vector<event_it>& res) = 0;
    virtual void reset_child_state() = 0;
public:
    void add_seed(const TaskSeed& ts);
    TestBundle next_task();
};


#endif //DD4AV_EMBED_TASKMAKERBASE_H
