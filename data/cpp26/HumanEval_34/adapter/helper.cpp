#include <concepts>
#include <cstdio>

template <typename T>
static bool test_equal(const T& result, const T& expected) {
    if constexpr (std::floating_point<T>) {
        return result == expected ||
               std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
    } else {
        return result == expected;
    }
}

template <typename T>
static void test_check(int c, const std::vector<T>& l, const std::vector<T>& expected) {
    const std::vector<T> result = unique(l);
    const bool ok = std::ranges::equal(
        result, expected, [](const T& a, const T& b) { return test_equal<T>(a, b); });
    if (!ok) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
