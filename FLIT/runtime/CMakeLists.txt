include_directories(type)
include_directories(util)
set(Z3_CXX_INCLUDE_DIRS "${DD4IDP_ROOT}/z3/include")
set(Z3_FOUND TRUE)
set(Z3_LIBRARIES "${DD4IDP_ROOT}/z3/bin/libz3.so")

set(CMAKE_MODULE_PATH "/opt/cmake-4.0.2/share/cmake-4.0/Modules")
find_package(Boost MODULE  REQUIRED )

# 使用找到的包
include_directories(${Boost_INCLUDE_DIRS})
link_directories(${Boost_LIBRARY_DIRS})

include_directories(${Z3_CXX_INCLUDE_DIRS})
file(GLOB_RECURSE SOURCES
        "*.cpp"
        "*.h"
)
list(FILTER SOURCES EXCLUDE REGEX "./dd4av_class/schedule/DPORBasedGraph/.*")
add_library(DD4AVRuntime SHARED
        ${SOURCES}
        ../module/dd4av_module/runtime/OutterFunction.h
        ${UTIL_SOURCES}
)
#target_compile_options(DD4AVRuntime PRIVATE  -fsanitize=address)
target_link_libraries(DD4AVRuntime ${Z3_LIBRARIES} stdc++fs boost_serialization boost_system boost_filesystem)