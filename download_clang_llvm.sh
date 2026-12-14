#!/usr/bin/env bash
# 在当前工作目录安装，适用于 Ubuntu 22.04 x86_64。
set -euo pipefail

die() { printf '错误：%s\n' "$*" >&2; exit 1; }
[[ $(uname -sm) == 'Linux x86_64' ]] || die '此安装包仅适用于 Linux x86_64。'
for tool in curl tar xz sha256sum flock; do
    command -v "$tool" >/dev/null || die "缺少 $tool，请先运行 sudo apt-get install curl tar xz-utils coreutils util-linux"
done

version=17.0.6
name="clang+llvm-$version-x86_64-linux-gnu-ubuntu-22.04"
archive="$name.tar.xz"
part="$archive.part"
url="https://github.com/llvm/llvm-project/releases/download/llvmorg-$version/$archive"
# 来源 https://github.com/bazel-contrib/toolchains_llvm/blob/master/tests/WORKSPACE
sha=884ee67d647d77e58740c1e645649e29ae9e8a6fe87c1376be0f3a30f3cc9ab3
target=./clang+llvm
echo "安装位置 $PWD/clang+llvm"
exec 9<.
flock -n 9 || die '当前目录已被锁定，请稍后重试。'
for file in "$part" "$archive"; do
    [[ ! -L "$file" && ( ! -e "$file" || -f "$file" ) ]] || die "路径异常 $file"
done
[[ ! -L "$target" && ( ! -e "$target" || -d "$target" ) ]] || die "请先检查 $target，它是链接或非目录文件。"

valid() {
    printf '%s  %s\n' "$sha" "$1" | sha256sum --check --status -
}

if [[ -f "$archive" ]]; then
    valid "$archive" || die "已有文件校验失败，请移走 $archive 后重试。"
else
    if [[ ! -f "$part" ]] || ! valid "$part"; then
        echo "正在下载 $archive（约 951 MB）"
        curl -q --fail --location --proto '=https' --connect-timeout 30 \
            --speed-limit 1024 --speed-time 120 --retry 5 --retry-delay 10 \
            --continue-at - --progress-bar --output "$part" "$url" ||
            die "下载失败，重新运行可续传。若无法续传，请移走 $part 后重试。"
        valid "$part" || die "SHA-256 不匹配，请移走 $part 后重新下载。"
    fi
    mv -T -- "$part" "$archive"
fi

stage=$(mktemp -d ./.llvm-install.XXXXXXXX)
backup=''
cleanup() {
    if [[ -n "$backup" && -d "$backup" && ! -e "$target" && ! -L "$target" ]]; then
        mv -T -- "$backup" "$target" || echo "自动恢复失败，旧目录位于 $backup" >&2
    fi
    rm -rf -- "$stage"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

echo '校验通过，正在解压并验证 Clang…'
tar -xJf "$archive" -C "$stage"
bin="$stage/$name/bin/clang"
[[ -x "$bin" ]] || die '解压后未找到可执行的 clang。'
info=$("$bin" --version) || die 'Clang 启动失败，请检查系统依赖。'
[[ "$info" == "clang version $version" || "$info" == "clang version $version"[[:space:]]* ]] ||
    die "Clang 版本不符，实际输出为 $info"

if [[ -d "$target" ]]; then
    backup="$target-backup-$(date +%Y%m%d-%H%M%S)-$$"
    [[ ! -e "$backup" && ! -L "$backup" ]] || die "备份路径已存在 $backup"
    mv -T -- "$target" "$backup"
    echo "原安装已备份到 $backup"
fi
mv -T -- "$stage/$name" "$target"
echo "安装完成，$info"
# 保留校验通过的压缩包，方便离线重装。
echo "可按需删除 $archive 以释放空间。"

