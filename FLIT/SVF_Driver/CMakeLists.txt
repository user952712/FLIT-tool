file(GLOB_RECURSE SOURCES
        "*.cpp"
        "*.h"
)
find_package(LLVM ${LLVM_VERSION} REQUIRED CONFIG PATHS "${DD4IDP_ROOT}/DD4AV-main/clang+llvm")
message(STATUS "LLVM STATUS:
    Version:                            ${LLVM_VERSION}
    Includes:                           ${LLVM_INCLUDE_DIRS}
    Libraries:                          ${LLVM_LIBRARY_DIRS}
    Build type:                         ${LLVM_BUILD_TYPE}
    RTTI enabled:                       ${LLVM_ENABLE_RTTI}
    Exceptions enabled:                 ${LLVM_ENABLE_EH}
    Dynamic lib:                        ${LLVM_LINK_LLVM_DYLIB}"
)
if(LLVM_LINK_LLVM_DYLIB)
    message(STATUS "Linking to LLVM dynamic shared library object")
    set(llvm_libs LLVM)
else()
    message(STATUS "Linking to separate LLVM static libraries")
    llvm_map_components_to_libnames(llvm_libs bitwriter core ipo irreader instcombine instrumentation target linker analysis scalaropts support)
endif()

add_definitions(${LLVM_DEFINITIONS})
include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
include_directories(${TP_PATH}/SVF/include)
add_executable(
        SVFScanner
        ${SOURCES}
)
#target_compile_options(DD4AVRuntime PRIVATE  -fsanitize=address)
target_link_libraries(SVFScanner  ${TP_PATH}/SVF/Release-build/lib/libSvf.a ${llvm_libs})