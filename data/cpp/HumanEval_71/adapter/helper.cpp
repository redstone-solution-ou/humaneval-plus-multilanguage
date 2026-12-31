static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    if (!std::isfinite(result) || !std::isfinite(expected)) {
        return false;
    }
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static void test_check(int c, double a, double b, double side_c, double expected) {
    const double result = triangle_area(a, b, side_c);
    if (!test_close(result, expected)) {
        std::cerr.precision(17);
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
