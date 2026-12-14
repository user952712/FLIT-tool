//
// Created by user on 2025/6/23.
//

#include <set>
#include <fstream>
#include <iostream>
#include "SourceManager.h"
#include "experimental/filesystem"
void SourceManager::set_target_path(const std::string &target_path) {
    std::experimental::filesystem::path p{target_path};
    root_dir = p.parent_path();
    this->target_name = p.stem();
    pri_path = root_dir+"/priority.txt";
}

// 辅助函数：去除字符串首尾的空格和引号
std::string trim_quotes(const std::string& str) {
    if (str.empty()) return "";

    size_t start = 0;
    size_t end = str.size() - 1;

    // 跳过开头的空白和引号
    while (start < str.size() && (std::isspace(str[start]) || str[start] == '\''))
        ++start;

    // 跳过结尾的空白、引号和方括号
    while (end > start && (std::isspace(str[end]) || str[end] == '\'' || str[end] == ']'))
        --end;

    if (start > end) return "";
    return str.substr(start, end - start + 1);
}




const std::string &SourceManager::getRootDir() const {
    return root_dir;
}

const std::string &SourceManager::getPriPath() const {
    return pri_path;
}

void SourceManager::extract_keypoints(const std::vector<std::string>& data) {
    std::set<std::pair<int, std::string>> seen;

    for (const auto& line : data) {
        // 跳过空行
        if (line.empty()) continue;

        std::istringstream iss(line);
        std::vector<std::string> tokens;
        std::string token;

        // 按逗号分割行
        while (std::getline(iss, token, ',')) {
            tokens.push_back(token);
        }
        // 检查是否有足够的分段
        if (tokens.size() < 4) continue;
        auto address = tokens[0].substr(1);
        auto type = trim_quotes(tokens[1]);
        // 提取位置信息和函数名
        std::string loc_str = trim_quotes(tokens[2]);
        std::string func_str = trim_quotes(tokens[3]);

        // 提取行号
        size_t colon_pos = loc_str.find_last_of(':');
        if (colon_pos == std::string::npos) continue;

        std::string line_num_str = loc_str.substr(colon_pos + 1);
        try {
            int line_num = std::stoi(line_num_str);
            auto keypoint = std::make_pair(line_num, func_str);
            // 避免重复添加相同的(行号,函数)对
            if (seen.find(keypoint) == seen.end()) {
                seen.insert(keypoint);
                // 确保同一行号不会映射到多个函数
                point_mes[line_num] = {type=="R"?PointMes::R:PointMes::W,address,func_str};
            }
        } catch (...) {
            // 忽略数字转换错误
        }
    }
}
const std::map<int, PointMes> &SourceManager::getPointMes() const {
    return point_mes;
}

