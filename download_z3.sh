#!/usr/bin/env bash
# Linux / Bash。在当前目录下安装 Z3 的静态库、头文件及命令行程序。
set -euo pipefail
die() { printf '错误：%s\n' "$*" >&2; exit 1; }
version=4.12.2
tag="z3-$version"
commit=e417f7d78509b2d0c9ebc911fee7632e6ef546b6
# https://opam.ocaml.org/packages/z3/z3.4.12.2/
sha=9f58f3710bd2094085951a75791550f547903d75fe7e2fcb373c5f03fc761b8f
prefix="$(pwd -P)/z3"
jobs=${JOBS:-4}
[[ $jobs =~ ^[1-9][0-9]*$ ]] || die 'JOBS 应为正整数。'
[[ ! -L ./z3 && ( ! -e ./z3 || -d ./z3 ) ]] || die '请检查 ./z3，它是链接或非目录文件。'

verify() {
    local dir=$1 info result
    [[ -s "$dir/lib/libz3.a" && -s "$dir/include/z3.h" &&
       -s "$dir/include/z3++.h" && -x "$dir/bin/z3" ]] || return 1
    info=$("$dir/bin/z3" -version) || return 1
    [[ "$info" == "Z3 version $version" || "$info" == "Z3 version $version "* ]] || return 1
    result=$(printf '(check-sat)\n' | "$dir/bin/z3" -in -smt2) || return 1
    [[ "$result" == sat ]]
}
if verify ./z3; then
    echo "已安装 Z3 $version，路径为 $prefix"
    exit 0
fi
for tool in cmake make python3 flock; do
    command -v "$tool" >/dev/null || die "缺少 $tool。Ubuntu 可运行 sudo apt-get install build-essential cmake python3 git wget util-linux"
done
exec 9<.
flock -n 9 || die '当前目录已锁定，请稍后重试。'
tmp=$(mktemp -d "$PWD/.z3-build.XXXXXXXX")
backup=''
cleanup() {
    if [[ -n "$backup" && -d "$backup" && ! -e ./z3 && ! -L ./z3 ]]; then
        mv -T -- "$backup" ./z3 || echo "请从 $backup 恢复原目录" >&2
    fi
    rm -rf -- "$tmp"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
SECONDS=0

echo "[1/3] 下载 Z3 $version 源码"
src="$tmp/git-src"
if command -v git >/dev/null && git clone --progress --depth 1 --branch "$tag" \
    https://github.com/Z3Prover/z3.git "$src" &&
    [[ $(git -C "$src" rev-parse HEAD) == "$commit" ]]; then
    echo 'Git 提交校验通过'
else
    echo 'Git 不可用、克隆失败或提交不符，改用 wget。'
    for tool in wget tar gzip sha256sum; do
        command -v "$tool" >/dev/null || die "备用下载方式需要 $tool"
    done
    src="$tmp/tar-src"
    mkdir "$src"
    wget --progress=bar:force:noscroll --tries=3 --timeout=60 \
        -O "$tmp/source.tar.gz" "https://github.com/Z3Prover/z3/archive/refs/tags/$tag.tar.gz"
    (cd "$tmp" && printf '%s  source.tar.gz\n' "$sha" | sha256sum -c -)
    tar -xzf "$tmp/source.tar.gz" --strip-components=1 -C "$src"
fi

echo "[2/3] 配置并编译，使用 $jobs 个并行任务"
cmake -S "$src" -B "$tmp/build" -G 'Unix Makefiles' \
    -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$prefix" \
    -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_INSTALL_BINDIR=bin -DCMAKE_INSTALL_INCLUDEDIR=include \
    -DZ3_BUILD_LIBZ3_SHARED=OFF -DZ3_BUILD_EXECUTABLE=ON
cmake --build "$tmp/build" --parallel "$jobs"

echo '[3/3] 暂存并检查安装结果'
DESTDIR="$tmp/stage" cmake --install "$tmp/build"
new="$tmp/stage$prefix"
verify "$new" || die '静态库、头文件、版本或求解测试未通过，原目录保持不变。'
if [[ -d ./z3 ]]; then
    backup="./z3-backup-$(date +%Y%m%d-%H%M%S)-$$"
    [[ ! -e "$backup" && ! -L "$backup" ]] || die "备份路径已存在 $backup"
    mv -T -- ./z3 "$backup"
    echo "旧目录已备份到 $backup"
fi
mv -T -- "$new" ./z3
echo "Z3 $version 安装完成，耗时 ${SECONDS} 秒"
echo "静态库 $prefix/lib/libz3.a"
echo "可执行文件 $prefix/bin/z3"

