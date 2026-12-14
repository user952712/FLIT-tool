//
// Created by user on 2025/7/8.
//
#include "DD4AVMain.h"
#include "dd4av_class/DD4AVRun.h"
#include "dd4av_class/OptionParser.h"
#include "dd4av_class/NoPGFRun.h"
#include "dd4av_class/NoCEERun.h"
#include "dd4av_class/NoSSGRun.h"

bool is_interrupt;
void __dd4av_main__(int num,char** args) {
    DEBUG("__dd4av_main__");
    OptionParser op{num,args};
    auto res= op.get_option("test_type");
    if (res=="thread"){
        is_interrupt = false;
    }else if (res=="interrupt"){
        is_interrupt = true;
    }else{
        std::cerr<<"error test type"<<std::endl;
        exit(-1);
    }
    DEBUG("parse option success");
    auto ev = op.get_option("experimental_version");
    if(ev=="False"){
        DD4AVRun dr{op};
        dr.execute();
    }else if(ev=="NoCEE"){
       NoCEERun dr(op);
         dr.execute();
     }else if(ev=="NoPGF"){
       NoPGFRun dr(op);
        dr.execute();
    }else if (ev=="NoSSG"){
        NoSSGRun dr(op);
        dr.execute();
    }else{
        std::cerr<<"no such experimental_version"<<std::endl;
        exit(-1);
    }
}

