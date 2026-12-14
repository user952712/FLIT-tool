#!/bin/bash

# For Mac
if [ $(command uname) == "Darwin" ]; then
	if ! [ -x "$(command -v greadlink)"  ]; then
		brew install coreutils
	fi
	BIN_PATH=$(greadlink -f "$0")
	ROOT_DIR=$(dirname $(dirname $(dirname $BIN_PATH)))
# For Linux
else
	BIN_PATH=$(readlink -f "$0")
	ROOT_DIR=$(dirname $(dirname $(dirname $BIN_PATH)))
fi

export ROOT_DIR=${ROOT_DIR}
export PATH=${ROOT_DIR}/clang+llvm/bin:${ROOT_DIR}/tool/SVF/Release-build/bin:$PATH
export LD_LIBRARY_PATH=${ROOT_DIR}/clang+llvm/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}

echo "Installation completed. Everything's fine!"

set -eux

# clean share memory
$ROOT_DIR/tool/staticAnalysis/clean_shm.py

# compile the program and get bit code
cd $ROOT_DIR/realworld_AV_NI/i2c_pca_isa_1
./clean.sh
start_time=$(date +%s.%3N)
clang -g -O0 -emit-llvm -c ./i2c_pca_isa_1.c -o i2c_pca_isa_1.bc

# perform static analysis
$ROOT_DIR/tool/staticAnalysis/staticAnalysis.sh i2c_pca_isa_1
$ROOT_DIR/tool/staticAnalysis/preAV.py -i static_analysis.i2c_pca_isa_1 -p priorityAll.txt -o potentialAV.txt
$ROOT_DIR/tool/staticAnalysis/removeRInOneFunc.py static_analysis.i2c_pca_isa_1 potentialAV.txt ConConfig.i2c_pca_isa_1

start_time2=$(date +%s.%3N)
# complie the instrumented program with ASAN
export Con_PATH=$ROOT_DIR/realworld_AV_NI/i2c_pca_isa_1/ConConfig.i2c_pca_isa_1
export Priority_PATH=$ROOT_DIR/realworld_AV_NI/i2c_pca_isa_1/priority.txt
$ROOT_DIR/tool/staticAnalysis/DBDS-INSTRU/dd4av-clang-fast -g -O0 -fsanitize=address -c ./i2c_pca_isa_1.c -o i2c_pca_isa_1.o
clang++ ./i2c_pca_isa_1.o $ROOT_DIR/tool/staticAnalysis/DBDS-INSTRU/DD4AVFunction.o -g -o i2c_pca_isa_1 -lpthread -fsanitize=address -ldl -rdynamic

# Save timing information to file for run.sh to use
end_time=$(date +%s.%3N)
elapsed=$(printf "%.3f" $(echo "scale=3;${end_time}-${start_time}"|bc))
elapsed2=$(printf "%.3f" $(echo "scale=3;${end_time}-${start_time2}"|bc))
echo "静态分析耗时 $elapsed 秒"
echo "插桩耗时 $elapsed2 秒"
echo "$elapsed" > static_analysis_time.txt
echo "$elapsed2" > instr_time.txt