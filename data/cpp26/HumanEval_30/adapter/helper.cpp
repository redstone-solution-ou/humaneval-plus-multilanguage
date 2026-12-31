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

static bool test_close(double result, double expected) {
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static void test_check(int c, const std::vector<double>& numbers, const std::vector<double>& expected) {
    const std::vector<double> result = get_positive(numbers);
    if (!std::ranges::equal(result, expected, test_close)) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
