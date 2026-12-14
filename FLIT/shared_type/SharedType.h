//
// Created by user on 2025/7/9.
//
#include <string>
#include <set>
#include <memory>
#include <map>
#include "list"
#include "vector"
#ifndef DD4AVPASS_SHAREDTYPE_H
#define DD4AVPASS_SHAREDTYPE_H
#include "iostream"
#include "functional"
//用于读取使用的输入结构
using InputStruct=std::map<int,uint8_t>;
//用于储存的输入结构
class Store_Input_t{
private:
    // 辅助函数确保 keys 排序
    void sort_keys();

public:
    std::vector<int> keys;
    std::vector<uint8_t> values;
    // 序列化方法
    void serialize(std::ofstream& outFile) const;

    // 反序列化方法
    void deserialize(std::ifstream& inFile);
    explicit Store_Input_t(const std::map<int,uint8_t>& mapping);
    InputStruct to_map()const;
    Store_Input_t();
    template<class ios>
    void print(ios& in)const {
        in<<"{";
        for (int i = 0; i < keys.size(); ++i) {
            in<<"["<<keys[i]<<":"<<(int)values[i]<<"]"<<",";
        }
        in<<"}"<<std::endl;
    }
    void swap(Store_Input_t& si) noexcept;
    // 使用默认拷贝和移动操作
    Store_Input_t(const Store_Input_t&) = default;
    Store_Input_t(Store_Input_t&&) noexcept = default;
    Store_Input_t& operator=(const Store_Input_t&) = default;
    Store_Input_t& operator=(Store_Input_t&&) noexcept = default;
    bool operator<(const Store_Input_t &rhs) const;

    bool operator>(const Store_Input_t &rhs) const;

    bool operator<=(const Store_Input_t &rhs) const;

    bool operator>=(const Store_Input_t &rhs) const;
};
struct skip_point_decide{
    int key{};
    bool decide{};
    bool is_symbolic{};

    skip_point_decide();

    skip_point_decide(int key, bool decide, bool isSymbolic);

    bool operator<(const skip_point_decide &rhs) const;
};
struct event_t{
    int key{-1};
    int tid{};
    int pri{};
    int line{};
    uint64_t address{};
    bool skip_need_solved = false;
    enum Type_t{
        R,W,SKIP,OTHER
    }type{};

    event_t(int key, int tid, int pri, int line, uint64_t address, Type_t type) : key(key), tid(tid), pri(pri),
                                                                                  line(line), address(address),
                                                                                  type(type) {}
    event_t() = default;
};

using event_it = event_t*;
struct Skip_Mest{
    std::list<skip_point_decide>skip_list;
    std::map<int,skip_point_decide*> mapping;
};
struct dump_mest{
    enum {
        ASSERT
    } dump_reason;
    int dump_line;
};
struct RunMes{
    int thread_num;
    std::shared_ptr<dump_mest>  dump_mes;
    std::vector<event_it> act_sch;
    Store_Input_t act_input;
    Skip_Mest act_skip;

    int last_diff_key_point = -1;
    double execute_time;
};

using ThreadFunc = void(*)();
struct Schedule{
    std::vector<event_it> exp_sch;
    std::map<int,bool> exp_skip;
    std::set<int> weak_point;
    Schedule(std::vector<event_it> &&expSch, const std::map<int,bool> &exp_skip) : exp_sch(expSch), exp_skip(exp_skip) {}
    Schedule(const std::vector<event_it> &expSch, const std::map<int,bool> &exp_skip) : exp_sch(expSch), exp_skip(exp_skip) {}

    Schedule() = default;

    explicit Schedule(const std::vector<event_it> &expSch) : exp_sch(expSch){}
    explicit Schedule(std::vector<event_it> &&expSch) : exp_sch(expSch){}
    // 序列化方法
    void serialize(std::ofstream& outFile) const;

    // 反序列化方法
    void deserialize(std::ifstream& inFile,const std::function<event_it (int)>&);
};


#include "iostream"
//Debug方法


//#define NDEBUG
class nouse{
public:
    template <class  T>
    nouse& operator<<(const T&){
        return *this;
    }
    nouse& operator<<(std::ostream& (*manip)(std::ostream&)) {
        return *this;
    }
};
extern nouse no;
#define DEBUG0
#ifdef DEBUG0
#define DEBUG(str)
#define debugger no
#define debugger2 no
#else
#define debugger std::cout
#define DEBUG(str) debugger2<<str
#ifdef DEBUG_MES
#define debugger2 std::cout
#else
#define debugger2 no
#endif
#endif


#endif //DD4AVPASS_SHAREDTYPE_H
