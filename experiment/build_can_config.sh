source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/../env.sh"
#需要全局变量：LLVM_PATH
#TEST_DIR_NAME 待测试文件夹名称
#TEST_DIR_PREFIX
#LIB_PATH
LLVM_PATH="${DD4IDP_ROOT}/clang+llvm"
TEST_DIR_NAME="blink1"
TEST_DIR_PREFIX="${DD4IDP_ROOT}/experiment/test_dir_8/realworld_AV_NI/"
LIB_PATH="${DD4IDP_ROOT}/experiment/lib"

export TEST_TYPE=interrupt
export TEST_DIR_FULL=$TEST_DIR_PREFIX/$TEST_DIR_NAME
export TEST_FUNCTION_MES_PATH=$TEST_DIR_FULL/priority.txt
export com_opt=""
echo "${LLVM_PATH}"
clang=${LLVM_PATH}/bin/clang-12
opt=${LLVM_PATH}/bin/opt
$clang -g  -fno-discard-value-names -emit-llvm -c $TEST_DIR_FULL/${TEST_DIR_NAME}.c -o $TEST_DIR_FULL/${TEST_DIR_NAME}.bc
$opt -load ${LIB_PATH}/libSIPass.so -O0  -S  $TEST_DIR_FULL/${TEST_DIR_NAME}.bc -o $TEST_DIR_FULL/module_1_${TEST_DIR_NAME}.ll
$opt -load ${LIB_PATH}/libDD4AVControllerInserterPass.so -O0  -S  $TEST_DIR_FULL/module_1_${TEST_DIR_NAME}.ll -o $TEST_DIR_FULL/module_2_${TEST_DIR_NAME}.ll
$opt -load ${LIB_PATH}/libDD4AVModulePass.so -O0  -S  $TEST_DIR_FULL/module_2_${TEST_DIR_NAME}.ll -o $TEST_DIR_FULL/module_3_${TEST_DIR_NAME}.ll
$clang ${com_opt}  $TEST_DIR_FULL/module_3_${TEST_DIR_NAME}.ll ${LIB_PATH}/libDD4AVModuleRuntime.so ${LIB_PATH}/libDD4AVRuntime.so ${LIB_PATH}/libsymcc-rt.so -o $TEST_DIR_FULL/${TEST_DIR_NAME}
export LD_LIBRARY_PATH=${DD4IDP_ROOT}/experiment/lib
/usr/bin/time -v timeout 1000 $TEST_DIR_FULL/${TEST_DIR_NAME}  -a -t interrupt -p -d 6 > $TEST_DIR_FULL/out.res 2> >(grep "Maximum resident set size" >> $TEST_DIR_FULL/out.res)
#$TEST_DIR_FULL/${TEST_DIR_NAME} -a -t interrupt -p -d 6 

