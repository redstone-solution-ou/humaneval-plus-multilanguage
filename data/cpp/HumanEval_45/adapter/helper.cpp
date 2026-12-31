#include <iomanip>
#include <limits>

static bool test_close(double result, double expected) {
    if (std::isnan(expected)) return std::isnan(result);
    if (std::isinf(expected) || std::isinf(result)) return result == expected;
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static void test_check(int c, double a, double h, double expected) {
    const double result = triangle_area(a, h);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": "
                  << std::setprecision(std::numeric_limits<double>::max_digits10)
                  << "got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
