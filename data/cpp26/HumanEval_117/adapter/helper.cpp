#include <cstdio>

static void test_check(int c, const std::string& s, std::int64_t n,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = select_words(s, n);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
