//
// Created by user on 2025/6/23.
//

#ifndef DD4AVCPP_SOURCEMANAGER_H
#define DD4AVCPP_SOURCEMANAGER_H
#include "string"
#include "map"
#include "Type.h"
/**
 * 负责管理各种配置文件
 * */
class SourceManager {
private:
    std::string root_dir;//待测试文件所在文件夹
    std::string target_name;
    std::string pri_path;
    std::map<int,PointMes> point_mes;
public:

    void set_target_path(const std::string& target_path);

    [[nodiscard]] const std::string &getRootDir() const;

    [[nodiscard]] const std::string &getPriPath() const;

    void extract_keypoints(const std::vector<std::string> &data);


    const std::map<int, PointMes> &getPointMes() const;


};


#endif //DD4AVCPP_SOURCEMANAGER_H
