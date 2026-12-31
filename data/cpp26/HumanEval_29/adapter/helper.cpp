static std::string test_show(const std::vector<std::string>& values) {
    std::string out = "[";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += '"';
        out += values[i];
        out += '"';
    }
    out += "]";
    return out;
}

static void test_check(int c, const std::vector<std::string>& strings, const std::string& prefix,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = filter_by_prefix(strings, prefix);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
