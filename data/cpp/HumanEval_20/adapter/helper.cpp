#include <iomanip>

static bool test_close(double result, double expected) {
    return result == expected ||
           std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& numbers,
                       const std::pair<double, double>& expected) {
    const std::pair<double, double> result = find_closest_elements(numbers);
    if (!test_close(result.first, expected.first) ||
        !test_close(result.second, expected.second)) {
        std::cerr << std::setprecision(17) << "case " << c << ": got ("
                  << result.first << ", " << result.second << "), expected ("
                  << expected.first << ", " << expected.second << ")" << std::endl;
        std::exit(1);
    }
}
