#!/bin/bash

BASE_DIR="$(pwd)"
TEST_DIR="${BASE_DIR}/test_dir_8/realworld_AV_NI"
LIB_DIR="${BASE_DIR}/lib"

export LD_LIBRARY_PATH="${LIB_DIR}:$LD_LIBRARY_PATH"

echo "开始运行 realworld_AV_NI 测试程序..."
echo "================================"

for prog in "blink1" "blink2" "blink3" \
            "brake1" "brake2" "brake3" \
            "i2c_pca_isa_1" "i2c_pca_isa_2" "i2c_pca_isa_3" \
            "i8xx_tco_1" "i8xx_tco_2" "i8xx_tco_3" \
            "logger1" "logger2" "logger3" \
            "wdt_pci_1" "wdt_pci_2" "wdt_pci_3"; do
    
    prog_path="${TEST_DIR}/${prog}/${prog}"
    out_file="${TEST_DIR}/${prog}/out.res"
    
    if [ -f "${prog_path}" ]; then
        cd "${TEST_DIR}/${prog}" 2>/dev/null || continue
        
        echo "测试: ${prog}"
        
        # 运行程序并收集输出
        /usr/bin/time -v timeout 1000 \
            ./"${prog}" -a -t interrupt -p -d 6 \
            > "${out_file}" \
            2> >(grep "Maximum resident set size" >> "${out_file}")

        output=$(cat "${out_file}")
        
        # 提取四项数据（与参考脚本完全一致）
        av_num=$(echo "$output" | grep -o "find av num:[[:space:]]*[0-9]*" | grep -o "[0-9]*$" || echo "0")
        input_sum=$(echo "$output" | grep -o "input_sum:[[:space:]]*[0-9]*" | grep -o "[0-9]*$" || echo "0")
        schedule_sum=$(echo "$output" | grep -o "schedule_sum:[[:space:]]*[0-9]*" | grep -o "[0-9]*$" || echo "0")
        execute_sum=$(echo "$output" | grep -o "execute_sum:[[:space:]]*[0-9]*" | grep -o "[0-9]*$" || echo "0")
        
        # 提取所有AV具体信息
        av_info=$(echo "$output" | sed -n '/---------------av:------------------/,/find av num:/p' | \
                  grep -E "^\{<[RW] [0-9]+>,<[RW] [0-9]+>,<[RW] [0-9]+>\}$" || echo "")
        
        # 输出结果（与参考脚本格式一致）
        echo "find av num:${av_num}, input_sum:${input_sum}, schedule_sum:${schedule_sum}, execute_sum:${execute_sum}"
        
        # 输出具体的AV信息
        if [ -n "$av_info" ]; then
            echo "AV patterns:"
            echo "$av_info" | while read -r line; do
                echo "  $line"
            done
        fi
        
        echo ""
        
        cd "${TEST_DIR}" 2>/dev/null
    else
        echo "测试: ${prog}"
        echo "  可执行文件不存在"
        echo ""
    fi
done

echo "================================"
echo "运行完成"
