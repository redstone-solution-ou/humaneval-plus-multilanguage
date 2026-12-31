#include <cstdio>

static void test_check(int c, const std::vector<std::int64_t>& lst, std::int64_t expected) {
    const std::int64_t result = skjkasdkd(lst);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
