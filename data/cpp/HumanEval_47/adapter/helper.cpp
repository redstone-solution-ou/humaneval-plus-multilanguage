#include <iomanip>

static bool test_close(double result, double expected) {
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static void test_check(int c, const std::vector<double>& l, double expected) {
    const double result = median(l);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": " << std::setprecision(17)
                  << "got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
