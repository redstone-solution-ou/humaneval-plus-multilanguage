#include <cstdio>

static void test_check(int c, const std::vector<std::int64_t>& numbers,
                       const std::tuple<std::int64_t, std::int64_t>& expected) {
    const std::tuple<std::int64_t, std::int64_t> result = sum_product(numbers);
    if (result != expected) {
        std::println(stderr, "case {}: got ({}, {}), expected ({}, {})", c,
                     std::get<0>(result), std::get<1>(result),
                     std::get<0>(expected), std::get<1>(expected));
        std::exit(1);
    }
}
