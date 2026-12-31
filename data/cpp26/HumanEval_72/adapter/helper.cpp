#include <cstdio>

static void test_check(int c, const std::vector<double>& q, double w, bool expected) {
    const bool result = will_it_fly(q, w);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
