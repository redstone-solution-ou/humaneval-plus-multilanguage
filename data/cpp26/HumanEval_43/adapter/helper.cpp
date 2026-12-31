static void test_check(int c, const std::vector<std::int64_t>& l, bool expected) {
    const bool result = pairs_sum_to_zero(l);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
