#include <iomanip>

static bool test_close(double result, double expected) {
    if (std::isnan(expected)) {
        return std::isnan(result);
    }
    if (std::isinf(expected) || std::isinf(result)) {
        return result == expected;
    }
    return std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static std::string test_show(const std::vector<double>& values) {
    std::ostringstream out;
    out << std::setprecision(17) << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out << ", ";
        }
        out << values[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<double>& numbers, const std::vector<double>& expected) {
    const std::vector<double> result = rescale_to_unit(numbers);
    bool ok = result.size() == expected.size();
    for (std::size_t i = 0; ok && i < expected.size(); ++i) {
        ok = test_close(result[i], expected[i]);
    }
    if (!ok) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
