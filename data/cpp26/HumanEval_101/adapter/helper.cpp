#include <cstdio>

static void test_check(int c, const std::string& s, const std::vector<std::string>& expected) {
    const std::vector<std::string> result = words_string(s);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
