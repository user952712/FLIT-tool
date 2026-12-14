// //
// // Created by user on 2025/9/19.
// //
//
// #ifndef DD4AV_EMBED_FILECACHE_H
// #define DD4AV_EMBED_FILECACHE_H
//
//
// #include <queue>
// #include "Type.h"
//
// class FileCache {
//     const std::string SERIALIZE_FILE_PREFIX="serialize";
//     const std::string SERIALIZE_FILE_POSTFIX=".temp";
//     struct CacheProp{
//         std::string  f_name;
//         long size;
//         CacheProp(const std::string &fName, long size);
//         CacheProp();
//     };
//     std::queue<CacheProp> file_list;
//     long tar_read_index;
//     int temp_file_index=0;
// public:
//     int MAX_QUEUE_SIZE = 1000000;
//     bool deserialize(std::queue<TestBundle> &tasks,const std::function<event_it (int)>& fun);
//
//     void serialize(std::queue<TestBundle> &tasks);
//
//     FileCache();
// };
//
//
// #endif //DD4AV_EMBED_FILECACHE_H
