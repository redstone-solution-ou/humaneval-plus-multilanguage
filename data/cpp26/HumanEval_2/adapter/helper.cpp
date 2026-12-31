static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, double number, double expected) {
    const double result = truncate_number(number);
    if (!test_close(result, expected)) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
