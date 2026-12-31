static bool test_close(double result, double expected) {
    return result == expected ||
           std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static bool test_equal(const std::vector<double>& result, const std::vector<double>& expected) {
    if (result.size() != expected.size()) {
        return false;
    }
    for (std::size_t i = 0; i < result.size(); ++i) {
        if (!test_close(result[i], expected[i])) {
            return false;
        }
    }
    return true;
}

static std::string test_show(const std::vector<double>& values) {
    std::ostringstream out;
    out.precision(17);
    out << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out << ", ";
        }
        out << values[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<double>& l, const std::vector<double>& expected) {
    const std::vector<double> result = sort_even(l);
    if (!test_equal(result, expected)) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
