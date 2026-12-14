#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/../env.sh"

# 简化的编译脚本 - 编译realworld_AS_NI目录

LLVM_PATH="${DD4IDP_ROOT}/clang+llvm"
TEST_DIR_PREFIX="${DD4IDP_ROOT}/experiment/test_dir_8/realworld_AS_NI"
LIB_PATH="${DD4IDP_ROOT}/experiment/lib"

export TEST_TYPE=interrupt
export LD_LIBRARY_PATH="$LIB_PATH:$LD_LIBRARY_PATH"

clang="${LLVM_PATH}/bin/clang-12"
opt="${LLVM_PATH}/bin/opt"

# 测试程序列表
PROGRAMS=(
    "blink1" "blink2" "blink3"
    "brake1" "brake2" "brake3"
    "i2c_pca_isa_1" "i2c_pca_isa_2" "i2c_pca_isa_3"
    "i8xx_tco_1" "i8xx_tco_2" "i8xx_tco_3"
    "logger1" "logger2" "logger3"
    "wdt_pci_1" "wdt_pci_2" "wdt_pci_3"
)

echo "编译 realworld_AS_NI 测试程序..."

for TEST_DIR_NAME in "${PROGRAMS[@]}"; do
    echo "编译: $TEST_DIR_NAME"
    
    TEST_DIR_FULL="$TEST_DIR_PREFIX/$TEST_DIR_NAME"
    
    if [ ! -d "$TEST_DIR_FULL" ] || [ ! -f "$TEST_DIR_FULL/${TEST_DIR_NAME}.c" ]; then
        echo "  跳过"
        continue
    fi
    
    cd "$TEST_DIR_FULL"
    
    export TEST_FUNCTION_MES_PATH="$TEST_DIR_FULL/priority.txt"
    export com_opt=""
    
    # 编译流程
    $clang -g -fno-discard-value-names -emit-llvm -c "${TEST_DIR_NAME}.c" -o "${TEST_DIR_NAME}.bc"
    $opt -load "${LIB_PATH}/libSIPass.so" -O0 -S "${TEST_DIR_NAME}.bc" -o "module_1_${TEST_DIR_NAME}.ll"
    $opt -load "${LIB_PATH}/libDD4AVControllerInserterPass.so" -O0 -S "module_1_${TEST_DIR_NAME}.ll" -o "module_2_${TEST_DIR_NAME}.ll"
    $opt -load "${LIB_PATH}/libDD4AVModulePass.so" -O0 -S "module_2_${TEST_DIR_NAME}.ll" -o "module_3_${TEST_DIR_NAME}.ll"
    $clang $com_opt "module_3_${TEST_DIR_NAME}.ll" \
        "${LIB_PATH}/libDD4AVModuleRuntime.so" \
        "${LIB_PATH}/libDD4AVRuntime.so" \
        "${LIB_PATH}/libsymcc-rt.so" \
        -o "${TEST_DIR_NAME}"
    
    if [ -f "${TEST_DIR_NAME}" ]; then
        chmod +x "${TEST_DIR_NAME}"
        echo "  ✅ 成功"
    else
        echo "  ❌ 失败"
    fi
    
    cd - > /dev/null
done

echo "完成"
