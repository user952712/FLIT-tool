# FLIT

FLIT 用于检测中断驱动程序中的断言异常和原子性违背。仓库 `FLIT-tool` 包含 FLIT 源码、两类测试集及其编译和运行脚本。

下文以 **Ubuntu 22.04 x86_64** 为例。除非另有说明，所有命令都在仓库根目录 `FLIT-tool/` 下执行。

## 1. 目录结构

安装依赖后，`clang+llvm/`、`z3/` 和 `FLIT/` 应位于同一级目录。

```text
FLIT-tool/
├── FLIT/                        # FLIT 源码
│   ├── CMakeLists.txt
│   ├── runtime/                 # 运行时系统和主控模块
│   ├── module/                  # 符号执行与插桩模块
│   ├── shared_type/             # 共享数据类型
│   ├── util/                    # 工具函数
│   └── thirty_party/            # 第三方依赖
├── experiment/
│   ├── test_dir_8/
│   │   ├── realworld_AS_NI/     # 断言检测测试集
│   │   └── realworld_AV_NI/     # 原子性违背检测测试集
│   ├── compile_as.sh
│   ├── run_as.sh
│   ├── compile_av.sh
│   └── run_av.sh
├── clang+llvm/                  # 单独安装
├── z3/                          # 单独安装
├── download_clang_llvm.sh
├── download_z3.sh
├── env.sh
└── README.md
```

## 2. 安装依赖

### 系统依赖

```bash
sudo apt update
sudo apt install -y build-essential cmake clang-12 libboost-all-dev \
    python3 git curl wget ca-certificates tar gzip xz-utils coreutils util-linux
```

构建 FLIT 时使用系统的 `clang-12` 和 `clang++-12`。项目还需要单独安装 Clang + LLVM 17.0.6 和 Z3 4.12.2。以下两种安装方式任选其一。

### 方式一：使用脚本安装

```bash
bash download_clang_llvm.sh
bash download_z3.sh
```

两个脚本都以执行命令时的工作目录为安装位置。Z3 默认使用 4 个并行任务编译。内存有限时，可将第二条命令改为 `JOBS=2 bash download_z3.sh`。

### 方式二：手动安装

1. 从 [LLVM 17.0.6 发布页](https://github.com/llvm/llvm-project/releases/tag/llvmorg-17.0.6) 下载 `clang+llvm-17.0.6-x86_64-linux-gnu-ubuntu-22.04.tar.xz`。解压后将包含 `bin/` 和 `lib/` 的目录放在仓库根目录下，命名为 `clang+llvm/`。
2. 从 [Z3 4.12.2 发布页](https://github.com/Z3Prover/z3/releases/tag/z3-4.12.2) 获取源码。使用 CMake 编译时，设置 `-DZ3_BUILD_LIBZ3_SHARED=OFF` 和 `-DCMAKE_INSTALL_LIBDIR=lib`，将安装前缀设为仓库根目录下的 `z3/`。确保生成静态库 `libz3.a`。

### 检查安装结果

```bash
/usr/bin/clang-12 --version
/usr/bin/clang++-12 --version
./clang+llvm/bin/clang --version
./z3/bin/z3 -version
ls -lh ./z3/lib/libz3.a ./z3/include/z3.h ./z3/include/z3++.h
```

## 3. 从终端构建 FLIT

```bash
cmake -S ./FLIT -B ./experiment/build \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER=/usr/bin/clang-12 \
    -DCMAKE_CXX_COMPILER=/usr/bin/clang++-12 \
    -DDD4IDP_ROOT="$PWD" &&
cmake --build ./experiment/build --parallel "$(nproc)"
```

`DD4IDP_ROOT` 是传给 CMake 的变量名，值应指向整个仓库 `FLIT-tool/`。命令中的 `$PWD` 会自动填入当前目录的绝对路径。如果项目已迁移到新路径且 CMake 报告缓存路径冲突，请使用新的构建目录重新配置。

## 4. 编译并运行测试

构建 FLIT 后，选择一类测试，先编译测试用例，再运行对应的脚本。

| 测试类型 | 测试集 | 编译脚本 | 运行脚本 |
| --- | --- | --- | --- |
| 断言检测 | `realworld_AS_NI/` | `compile_as.sh` | `run_as.sh` |
| 原子性违背检测 | `realworld_AV_NI/` | `compile_av.sh` | `run_av.sh` |

**断言检测**

```bash
(cd experiment && bash compile_as.sh && bash run_as.sh)
```

**原子性违背检测**

```bash
(cd experiment && bash compile_av.sh && bash run_av.sh)
```

括号中的命令在 `experiment/` 下执行。编译成功后才会运行测试，结束后终端仍位于仓库根目录。


## 5. 读懂测试结果

以下为 `blink1` 一次原子性违背检测的输出节选。具体结果以实际运行为准。

```text
av analysis:
summary:
av:
{<R 95>,<W 120>,<W 95>}
...
find av num:6
...
schedule_sum:16
execute_sum:16
进程已结束，退出代码为 0
```

- `find av num:6` 表示这次运行报告了 6 个原子性违背。
- 退出代码 `0` 表示测试进程正常结束。即使进程正常退出，FLIT 仍可能报告原子性违背。
- 分析性能时，可结合 `all_time`、`all_analysis_time`、`solve_time` 等耗时字段以及调度和执行计数查看。

