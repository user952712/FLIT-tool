project(SIPass)
cmake_minimum_required(VERSION 3.5)
#add_subdirectory(runtime)
add_library(SIPass MODULE
        Main.cpp
        Runtime.cpp
        SymbolizePass.cpp
        Symbolizer.cpp
        ForceInlinePass.cpp
        CreateGlobalArrayPass.h
        CreateGlobalArrayPass.cpp
        ${UTIL_SOURCES}
)
find_package(LLVM REQUIRED CONFIG PATHS "${DD4IDP_ROOT}/DD4AV-main/clang+llvm")
add_definitions(${LLVM_DEFINITIONS})
include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-rtti -fpic -O3 -funroll-loops -Wall -D_FORTIFY_SOURCE=2 -g -Wno-vla-extension -Wno-unknown-warning-option -Wno-pointer-sign -Wno-variadic-macros -fPIC")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fno-rtti -fpic -O3 -funroll-loops -Wall -D_FORTIFY_SOURCE=2 -g -Wno-vla-extension -Wno-unknown-warning-option -Wno-pointer-sign -Wno-variadic-macros -fPIC")

set(CMAKE_MODULE_LINKER_FLAGS "${CMAKE_MODULE_LINKER_FLAGS} -Wl,-flat_namespace -Wl,-undefined,suppress")

