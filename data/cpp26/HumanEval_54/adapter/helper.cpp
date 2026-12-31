#include <cstdio>

static void test_check(int c, const std::string& s0, const std::string& s1, bool expected) {
    const bool result = same_chars(s0, s1);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
