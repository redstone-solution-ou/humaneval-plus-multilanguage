#include <iomanip>

static std::string test_show(const std::vector<double>& values) {
    std::ostringstream out;
    out << std::setprecision(17) << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) out << ", ";
        out << values[i];
    }
    out << "}";
    return out.str();
}

static bool test_equal(const std::vector<double>& result, const std::vector<double>& expected) {
    if (result.size() != expected.size()) return false;
    for (std::size_t i = 0; i < result.size(); ++i) {
        if (result[i] == expected[i]) continue;
        const double tolerance = 1e-06 + 1e-7 * std::fabs(expected[i]);
        if (!(std::fabs(result[i] - expected[i]) <= tolerance)) return false;
    }
    return true;
}

static void test_check(int c, std::int64_t n, const std::vector<double>& expected) {
    const std::vector<double> result = tri(n);
    if (!test_equal(result, expected)) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
