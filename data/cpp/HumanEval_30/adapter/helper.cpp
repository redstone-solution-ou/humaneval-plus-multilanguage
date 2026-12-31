static bool test_close(double result, double expected) {
    return result == expected ||
           std::fabs(result - expected) <= 1e-06 + 1e-7 * std::fabs(expected);
}

static std::string test_show(const std::vector<double>& v) {
    std::ostringstream out;
    out.precision(17);
    out << "{";
    for (std::size_t i = 0; i < v.size(); ++i) {
        if (i > 0) out << ", ";
        out << v[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<double>& l, const std::vector<double>& expected) {
    const std::vector<double> result = get_positive(l);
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
