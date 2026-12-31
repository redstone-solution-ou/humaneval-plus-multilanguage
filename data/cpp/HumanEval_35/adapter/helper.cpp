#include <iomanip>

static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    if (!std::isfinite(result) || !std::isfinite(expected)) {
        return std::isnan(result) && std::isnan(expected);
    }
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static void test_check(int c, const std::vector<double>& numbers, double expected) {
    const double result = max_element(numbers);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": " << std::setprecision(17)
                  << "got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
