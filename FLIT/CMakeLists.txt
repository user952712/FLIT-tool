cmake_minimum_required(VERSION 3.16)
project(DD4AV_embed)

# 方式1：检查是否通过-D参数传入（CLion的CMake options）
if(DEFINED DD4IDP_ROOT)
    message(STATUS "DD4IDP_ROOT from -D parameter: ${DD4IDP_ROOT}")
else()
    # 方式2：检查环境变量
    if(DEFINED ENV{DD4IDP_ROOT})
        set(DD4IDP_ROOT $ENV{DD4IDP_ROOT} CACHE PATH "Path to DD4IDP")
        message(STATUS "DD4IDP_ROOT from environment: ${DD4IDP_ROOT}")
    else()
        # 方式3：设置默认值
        set(DD4IDP_ROOT "/home/zihe/Desktop/DD4IDP" CACHE PATH "Path to DD4IDP")
        message(STATUS "DD4IDP_ROOT set to default: ${DD4IDP_ROOT}")
    endif()
endif()

set(CMAKE_CXX_STANDARD 20)
# 1. 定义公共目录路径变量 (CACHE INTERNAL 确保子项目可见)
set(UTIL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/util" CACHE INTERNAL "公共源文件目录")

# 2. 收集公共目录下的所有cpp文件
file(GLOB_RECURSE UTIL_SOURCES "${UTIL_DIR}/*.cpp" "shared_type/*.cpp")
add_library(DD4AVControllerInserterPass MODULE
        DD4AVControllerInserterPass.cpp
        DD4AVControllerInserterPass.h
        PassRegister.cpp
        ExternFunction.h
        ExternFunction.cpp
        runtime/type/Type.h
        shared_type/shixian.cpp
        ${UTIL_SOURCES}
)
include_directories(shared_type)
include_directories(util)


# 3. 将文件列表设为全局可见
set(UTIL_SOURCES ${UTIL_SOURCES} CACHE INTERNAL "公共源文件列表")
set(TP_PATH "${CMAKE_CURRENT_SOURCE_DIR}/thirty_party" CACHE INTERNAL "公共源文件目录")
add_subdirectory(runtime)
add_subdirectory(module/symbol_execute/runtime)
add_subdirectory(module/symbol_execute)
add_subdirectory(module/dd4av_module)
add_subdirectory(summarize)
#add_subdirectory(SVF_Driver)
find_package(LLVM REQUIRED CONFIG PATHS "${DD4IDP_ROOT}/clang+llvm")
add_definitions(${LLVM_DEFINITIONS})
include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-rtti -fpic -O3 -funroll-loops -Wall -D_FORTIFY_SOURCE=2 -g -Wno-vla-extension -Wno-unknown-warning-option -Wno-pointer-sign -Wno-variadic-macros -fPIC")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fno-rtti -fpic -O3 -funroll-loops -Wall -D_FORTIFY_SOURCE=2 -g -Wno-vla-extension -Wno-unknown-warning-option -Wno-pointer-sign -Wno-variadic-macros -fPIC")

set(CMAKE_MODULE_LINKER_FLAGS "${CMAKE_MODULE_LINKER_FLAGS} -Wl,-flat_namespace -Wl,-undefined,suppress")
set(DEST_DIR "${DD4IDP_ROOT}/experiment/lib")

add_custom_target(buildAll ALL
        COMMAND ${CMAKE_COMMAND} -E copy
        $<TARGET_FILE:SymCCRtShared>
        $<TARGET_FILE:DD4AVRuntime>
        $<TARGET_FILE:DD4AVModuleRuntime>
        $<TARGET_FILE:DD4AVControllerInserterPass>
        $<TARGET_FILE:DD4AVModulePass>
        $<TARGET_FILE:SIPass>
        $<TARGET_FILE:summarize>
        "${DEST_DIR}/"
        DEPENDS SymCCRtShared DD4AVRuntime DD4AVModuleRuntime DD4AVControllerInserterPass DD4AVModulePass SIPass summarize
        COMMENT "Copying executable to ${DEST_DIR}"
)