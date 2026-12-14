//
// Created by user on 2025/6/16.
//

#ifndef DD4AVCPP_OPTIONPARSER_H
#define DD4AVCPP_OPTIONPARSER_H
#include <map>
#include "cmdline/cmdline.h"

class OptionParser {
private:
    cmdline::parser parser;
    int num;
    char **args;
public:
    OptionParser(int num,char** args):num(num),args(args){
        parse_options(num,args);
    }

    void parse_options(int num,char** args);
    std::string get_option(const std::string& name){
        return parser.get<std::string>(name);
    }
    int get_int_option(const std::string& name){
        return parser.get<int>(name);
    }
    long double get_long_double_option(const std::string& name){
        return parser.get<long double>(name);
    }
    bool has_option(const std::string& name){
        return parser.exist(name);
    }
    std::pair<int,char**> get_args(){
        return {num,args};
    }
};


#endif //DD4AVCPP_OPTIONPARSER_H
