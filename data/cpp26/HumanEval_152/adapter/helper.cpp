static std::string test_show(const std::vector<std::int64_t>& values) {
    std::string out = "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += std::to_string(values[i]);
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::vector<std::int64_t>& game, const std::vector<std::int64_t>& guess,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = compare(game, guess);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result) << ", expected " << test_show(expected)
                  << std::endl;
        std::exit(1);
    }
}
