// //
// // Created by user on 2025/9/19.
// //
//
// #include <fstream>
// #include <boost/filesystem.hpp>
// #include "FileCache.h"
// #include "DomainSerialize.h"
// // 辅助函数：安全删除文件
// bool FileCache::deserialize(std::queue<TestBundle> &tasks, const std::function< event_it (int)>& fun) {
//     if(!get_event_cache_fun){
//         get_event_cache_fun = fun;
//     }
//     if (file_list.empty()){
//         return false;
//     }
//     auto prop = file_list.front();
//
//     std::ifstream ifs(prop.f_name);
//     boost::archive::text_iarchive ia(ifs);
//     for (int i = 0; i < prop.size; ++i) {
//         tasks.emplace();
//         ia >> tasks.back();
//     }
//     remove(prop.f_name.c_str());
//     file_list.pop();
//     return true;
// }
//
// void FileCache::serialize(std::queue<TestBundle> &tasks) {
//     auto name = SERIALIZE_FILE_PREFIX+std::to_string(temp_file_index++)+SERIALIZE_FILE_POSTFIX;
//     std::ofstream ofs(name);
//     boost::archive::text_oarchive oa(ofs);
//     long  size = 0;
//     while (tasks.size()>MAX_QUEUE_SIZE/2){
//         auto tar = tasks.front();
//         tasks.pop();
//         oa << tar;
//         size++;
//     }
//     file_list.emplace(name,size);
// }
//
// namespace fs = boost::filesystem;
// void deleteTempFiles(const fs::path& directoryPath) {
//     try {
//         std::vector<fs::path> deletedFiles;
//
//         // 检查目录是否存在
//         if (!fs::exists(directoryPath) || !fs::is_directory(directoryPath)) {
//             std::cerr << "错误: 目录 " << directoryPath << " 不存在或不是一个有效目录！" << std::endl;
//             return;
//         }
//
//         // 遍历目录中的所有文件
//         for (const auto& entry : fs::directory_iterator(directoryPath)) {
//             if (fs::is_regular_file(entry.status())) {
//                 // 检查文件扩展名是否为 .temp
//                 if (entry.path().extension() == ".temp") {
//                     try {
//                         // 删除文件
//                         fs::remove(entry.path());
//                         deletedFiles.push_back(entry.path());
//                     } catch (const fs::filesystem_error& e) {
//                         std::cerr << "无法删除文件 " << entry.path() << ": " << e.what() << std::endl;
//                     }
//                 }
//             }
//         }
//
//         // 输出删除结果
//         if (deletedFiles.empty()) {
//             std::cout << "未找到任何 .temp 文件。" << std::endl;
//         } else {
//             std::cout << "已删除以下 .temp 文件：" << std::endl;
//             for (const auto& file : deletedFiles) {
//                 std::cout << " - " << file.filename().string() << std::endl;
//             }
//         }
//     } catch (const fs::filesystem_error& e) {
//         std::cerr << "文件系统错误: " << e.what() << std::endl;
//     } catch (const std::exception& e) {
//         std::cerr << "错误: " << e.what() << std::endl;
//     }
// }
// FileCache::FileCache() {
//     deleteTempFiles(".");
// }
//
// FileCache::CacheProp::CacheProp() {
//
// }
//
// FileCache::CacheProp::CacheProp(const std::string &fName, long size) : f_name(fName), size(size) {
//
// }
