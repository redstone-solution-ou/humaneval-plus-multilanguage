static bool test_close(double result, double expected) {
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& l, const std::vector<double>& expected) {
    const std::vector<double> result = incr_list(l);
    if (!std::ranges::equal(result, expected, test_close)) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
