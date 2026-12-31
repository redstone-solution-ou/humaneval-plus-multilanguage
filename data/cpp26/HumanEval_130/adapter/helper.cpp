static std::string test_show(const std::vector<double>& values) {
    std::string out = "[";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += std::format("{}", values[i]);
    }
    out += "]";
    return out;
}

static bool test_close(const std::vector<double>& result, const std::vector<double>& expected) {
    if (result.size() != expected.size()) {
        return false;
    }
    for (std::size_t i = 0; i < expected.size(); ++i) {
        const double tolerance = 1e-06 + 1e-7 * std::abs(expected[i]);
        if (!(std::abs(result[i] - expected[i]) <= tolerance)) {
            return false;
        }
    }
    return true;
}

static void test_check(int c, std::int64_t n, const std::vector<double>& expected) {
    const std::vector<double> result = tri(n);
    if (!test_close(result, expected)) {
        std::cerr << "case " << c << ": tri(" << n << ") returned " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
