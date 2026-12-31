#include <cstdio>

static void test_check(int c, const std::vector<std::int64_t>& l, bool expected) {
    const bool result = monotonic(l);
    if (result != expected) {
        std::println(stderr, "case {}: monotonic({}) returned {}, expected {}", c, l, result, expected);
        std::exit(1);
    }
}
