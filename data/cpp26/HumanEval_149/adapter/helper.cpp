#include <cstdio>

static void test_check(int c, const std::vector<std::string>& lst,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = sorted_list_sum(lst);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
