#include <iomanip>

static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static void test_check(int c, double number, double expected) {
    const double result = truncate_number(number);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": " << std::setprecision(17)
                  << "truncate_number(" << number << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
