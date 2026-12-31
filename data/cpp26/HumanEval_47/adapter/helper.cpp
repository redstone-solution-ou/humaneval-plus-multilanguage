static bool test_close(double result, double expected) {
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& l, double expected) {
    const double result = median(l);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": median returned " << std::format("{}", result)
                  << ", expected " << std::format("{}", expected) << std::endl;
        std::exit(1);
    }
}
