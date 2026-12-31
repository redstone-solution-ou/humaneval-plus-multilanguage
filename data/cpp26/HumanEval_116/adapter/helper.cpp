#include <cstdio>

static void test_check(int c, const std::vector<std::int64_t>& arr,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = sort_array(arr);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
