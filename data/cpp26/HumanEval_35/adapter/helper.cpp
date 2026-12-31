#include <cstdio>

static bool test_close(double result, double expected) {
    return result == expected ||
           std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& l, double expected) {
    const double result = ::max_element(l);
    if (!test_close(result, expected)) {
        std::println(stderr, "case {}: max_element({}) returned {}, expected {}", c, l, result, expected);
        std::exit(1);
    }
}
