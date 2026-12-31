#include <cstdio>

static void test_check(int c, std::int64_t n, const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = f(n);
    if (result != expected) {
        std::println(stderr, "case {}: f({}) returned {}, expected {}", c, n, result, expected);
        std::exit(1);
    }
}
