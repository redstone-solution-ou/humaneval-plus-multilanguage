static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    if (std::isnan(expected)) {
        return std::isnan(result);
    }
    if (!std::isfinite(result) || !std::isfinite(expected)) {
        return false;
    }
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& numbers, double expected) {
    const double result = mean_absolute_deviation(numbers);
    if (!test_close(result, expected)) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
