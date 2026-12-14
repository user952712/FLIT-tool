#!/bin/bash

BASE_DIR="$(pwd)"
TEST_DIR="${BASE_DIR}/test_dir_8/realworld_AS_NI"
LIB_DIR="${BASE_DIR}/lib"

echo "开始运行断言检测程序..."
echo "========================================"

# 测试所有程序
for prog in "blink1" "blink2" "blink3" \
            "brake1" "brake2" "brake3" \
            "i2c_pca_isa_1" "i2c_pca_isa_2" "i2c_pca_isa_3" \
            "i8xx_tco_1" "i8xx_tco_2" "i8xx_tco_3" \
            "logger1" "logger2" "logger3" \
            "wdt_pci_1" "wdt_pci_2" "wdt_pci_3"; do
    
    prog_path="${TEST_DIR}/${prog}/${prog}"
    out_file="${TEST_DIR}/${prog}/out.res"
    
    if [ ! -f "${prog_path}" ]; then
        echo "测试: ${prog}"
        echo "  断言数量: 0 (可执行文件不存在)"
        echo ""
        continue
    fi
    
    echo "测试: ${prog}"
    
    # 在子shell中运行，确保环境独立
    (
        # 设置环境变量
        export LD_LIBRARY_PATH="${LIB_DIR}:$LD_LIBRARY_PATH"
        
        cd "${TEST_DIR}/${prog}"
        
        # 根据程序名设置-d参数
        if [ "$prog" = "logger3" ]; then
            ./"${prog}" -t interrupt -p -d 3 > "${out_file}" 2>&1
        else
            ./"${prog}" -t interrupt -p -d 6 > "${out_file}" 2>&1
        fi
        
        # 提取断言数量
        assert_num=$(grep "find assert bug num:" "${out_file}" | awk -F: '{print $NF}' | grep -o '[0-9]\+' | head -1)
        
        if [ -z "$assert_num" ]; then
            assert_num=0
        fi
        
        # 提取断言行号
        line_numbers=""
        if [ "$assert_num" -gt 0 ]; then
            line_numbers=$(grep "in line:" "${out_file}" | sed 's/.*in line:[[:space:]]*//' | awk '{print $1}' | grep -o '^[0-9]\+' | sort -u -n | tr '\n' ',' | sed 's/,$//')
        fi
        
        # 输出结果
        if [ -n "$line_numbers" ]; then
            echo "  断言数量: $assert_num"
            echo "  断言行号: $line_numbers"
        else
            if [ "$assert_num" -gt 0 ]; then
                echo "  断言数量: $assert_num"
                echo "  断言行号: 未找到具体行号"
            else
                echo "  断言数量: 0"
                echo "  断言行号: 无"
            fi
        fi

    )
    
    echo ""
done

echo "========================================"
echo "运行完成"
