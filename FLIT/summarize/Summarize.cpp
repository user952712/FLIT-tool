//
// Created by user on 2025/7/30.
//
#include <iostream>
#include <fstream>
#include <experimental/filesystem>
#include <vector>
#include <map>
#include <string>
#include <sstream>
#include <algorithm>
#include "cmdline/cmdline.h"
namespace fs = std::experimental::filesystem;
cmdline::parser p;
struct Res {
    std::string target_name;
    std::map<std::string, double> prop;
};

std::vector<Res> parseResults(const fs::path& root_dir, const std::string& filename,bool assert = false) {
    std::vector<Res> results;
    // 定义需要查找的前缀列表
    const std::vector<std::string> prefixes = {
            "all_time:", "all_execute_time:",
            "all_schedule_make_time:","solve_time:",
            "all_analysis_time:","input_sum:",
            "execute_sum:",assert?"find assert bug num:":"find av num:",
            "schedule_sum:","\tMaximum resident set size (kbytes): ","generated_reduction:"
    };
    // 遍历根目录下的所有子文件夹
    for (const auto& entry : fs::directory_iterator(root_dir)) {
        if (!is_directory(entry.path())) continue;

        //寻找build_time
        fs::path bild_path = entry.path() / "buildtime.res";
        if (!fs::exists(bild_path) || !fs::is_regular_file(bild_path)) {
            std::cerr << "Warning: File not found - " << bild_path << std::endl;
            continue;
        }
        std::ifstream b_file(bild_path);
        std::string last;
        std::string line;
        while (std::getline(b_file, line)) {
            last = line;
        }
        double  d = std::atof(last.c_str());

        Res res;
        res.prop["build_time"] = d;
        res.target_name = entry.path().filename().string();
        fs::path file_path = entry.path() / filename;

        // 检查目标文件是否存在
        if (!fs::exists(file_path) || !fs::is_regular_file(file_path)) {
            std::cerr << "Warning: File not found - " << file_path << std::endl;
            continue;
        }

        // 打开文件并逐行读取
        std::ifstream file(file_path);
        if (!file.is_open()) {
            std::cerr << "Error opening file: " << file_path << std::endl;
            continue;
        }

        while (std::getline(file, line)) {
            // 跳过空行
            if (line.empty()) continue;

            // 检查行是否包含目标前缀
            auto it = std::find_if(prefixes.begin(), prefixes.end(),
                                   [&](const std::string& prefix) {
                                       return line.find(prefix) == 0;
                                   });

            if (it != prefixes.end()) {
                // 提取前缀后的数字部分
                std::string value_str = line.substr(it->length());
                std::istringstream iss(value_str);
                double value;

                // 尝试转换数字
                if (iss >> value) {
                    // 使用前缀作为key（不带冒号）
                    std::string key = it->substr(0, it->length() - 1);
                    res.prop[key] = value;
                } else {
                    std::cerr << "Warning: Invalid number format in "
                              << file_path << ": " << line << std::endl;
                }
            }
        }
        file.close();

        // 仅当找到有效数据时才添加到结果
        if (!res.prop.empty()) {
            results.push_back(std::move(res));
        }
    }
    return results;
}
void output(const std::string &f_name,const std::vector<Res>& result){
    std::ofstream out{f_name};
    out<<"target";
    auto& f = result.front();
    for (auto& p:f.prop) {
        out<<","<<p.first;
    }
    out<<std::endl;
    for (const auto& res : result) {
        out<<res.target_name;
        for (const auto& [key, value] : res.prop) {
            out<<","<<value;
        }
        out<< std::endl;
    }
}
// 示例用法：
int main(int num,char** args) {
    p.add<std::string>("res_dir",'r',"res dir which has blink1,brake1....", true);
    p.parse(num,args);
    auto& dir = p.get<std::string>("res_dir");

//    std::vector<Res> result = parseResults(dir, "out_nossg.res",false);
//    output("out_nossg.csv",result);
//    // 打印结果
    std::vector<Res> result = parseResults(dir, "out.res");
    output("out.csv",result);
//
//    std::vector<Res> result = parseResults(dir, "out.res");
//    std::vector<Res> result_nocee = parseResults(dir, "out_nocee.res");
//    std::vector<Res> result_nopgf = parseResults(dir, "out_nopgf.res");
//    output("out.csv",result);
//    output("out_nocee.csv",result_nocee);
//    output("out_nopgf.csv",result_nopgf);
    return 0;
}