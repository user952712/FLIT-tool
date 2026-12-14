//
// Created by user on 2025/6/16.
//

#include "OptionParser.h"

void OptionParser::parse_options(int num, char **args) {
    /*
     * // 加入指定类型的输入參数
    // 第一个參数：长名称
    // 第二个參数：短名称（'\0'表示没有短名称）
    // 第三个參数：參数描写叙述
    // 第四个參数：bool值，表示该參数是否必须存在（可选。默认值是false）
    // 第五个參数：參数的默认值（可选，当第四个參数为false时该參数有效）
     * */
    //library_path
    parser.add<int>("runs",'f',"run limits",false,0);
    parser.add<long double>("timeout",'m',"run time limits",false,3600);
    parser.add<int>("bug_depth",'d',"k context switch limits",false,10);
    parser.add<std::string>("experimental_version",'e',"experimental versions for testing only",false,"False");
    parser.add<std::string>("test_type",'t',"Test program type,for example: thread or interrupt", false,"thread");
    //bugDepth
    //bool类型
    parser.add("atomic_violation", 'a', "whether if open atomic_violation check");
    parser.add("prefix_input_ignore", 'p', "open prefix_input_ignore function");
//parser.add("enable-memoryleak",'L',"whether if open memory leak");
    parser.parse_check(num,args);
}
