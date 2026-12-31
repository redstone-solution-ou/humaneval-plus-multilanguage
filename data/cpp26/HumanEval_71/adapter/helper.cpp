#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <print>

static bool test_close(double result, double expected) {
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, double side_a, double side_b, double side_c, double expected) {
    const double result = triangle_area(side_a, side_b, side_c);
    if (!test_close(result, expected)) {
        std::println(stderr, "case {}: triangle_area({}, {}, {}) returned {}, expected {}",
                     c, side_a, side_b, side_c, result, expected);
        std::exit(1);
    }
}
