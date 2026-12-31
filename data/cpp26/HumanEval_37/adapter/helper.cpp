#include <cstdio>

static bool test_equal(std::int64_t result, std::int64_t expected) {
    return result == expected;
}

static bool test_equal(double result, double expected) {
    return result == expected ||
           std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

template <typename T>
static void test_check(int c, const std::vector<T>& l, const std::vector<T>& expected) {
    const std::vector<T> result = sort_even(l);
    const bool ok = std::ranges::equal(
        result, expected, [](T a, T b) { return test_equal(a, b); });
    if (!ok) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
