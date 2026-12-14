//
// Created by user on 2025/7/28.
//
#include "util.h"
// 计算整数平方根 (最大整数 t 满足 t*t <= n)
size_t isqrt(size_t n) {
    if (n == 0) return 0;
    size_t lo = 1, hi = n;
    while (lo < hi) {
        size_t mid = lo + (hi - lo + 1) / 2;
        if (mid > n / mid) { // 防止溢出，等价于 mid*mid > n
            hi = mid - 1;
        } else {
            lo = mid;
        }
    }
    return lo;
}

// 计算安全范围的上限 MAX_SAFE
size_t calculate_max_safe() {
    size_t s = std::numeric_limits<size_t>::max();
    if (s == 0) return 0;
    size_t t = isqrt(s); // t 是满足 t*t <= s 的最大整数
    // 确保 (t+1)^2 > s（即 t 是 floor(sqrt(s))）
    if (t < s / t) t++; // 调整 t 到满足 (t-1)^2 <= s < t^2
    t--; // 此时 (t)^2 <= s 成立
    return t; // 满足 (MAX_SAFE+1)^2 = (t)^2 <= s
}

const size_t MAX_SAFE = calculate_max_safe();

// 检查是否可安全映射
bool is_mappable(size_t index, size_t num) {
    return (index <= MAX_SAFE && num <= MAX_SAFE);
}

// 映射函数
size_t mapping_two_num(size_t index, size_t num) {
    if (!is_mappable(index, num)) {
        return std::numeric_limits<size_t>::max(); // 返回 SIZE_MAX 表示失败
    }
    if (index >= num) {
        return index * index + index + num;
    } else {
        return num * num + index;
    }
}

// 逆向映射函数
void unmapping(size_t z, size_t *index, size_t *num) {
    if (z == std::numeric_limits<size_t>::max()) {
        *index = std::numeric_limits<size_t>::max();
        *num = std::numeric_limits<size_t>::max();
        return;
    }
    if (z == 0) {
        *index = 0;
        *num = 0;
        return;
    }
    size_t t = isqrt(z); // 整数平方根
    size_t square = t * t;
    size_t diff = z - square;
    if (diff >= t) {
        *index = t;
        *num = diff - t;
    } else {
        *index = diff;
        *num = t;
    }
}