#include <cstdio>

static void test_check(int c, const std::string& planet1, const std::string& planet2,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = bf(planet1, planet2);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
