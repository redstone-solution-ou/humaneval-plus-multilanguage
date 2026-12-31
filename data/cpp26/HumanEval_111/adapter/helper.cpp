#include <cstdio>

static void test_check(int c, const std::string& test, const std::map<std::string, std::int64_t>& expected) {
    const std::map<std::string, std::int64_t> result = histogram(test);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
