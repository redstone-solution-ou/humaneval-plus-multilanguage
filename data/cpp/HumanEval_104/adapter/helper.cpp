static std::string test_show(const std::vector<std::int64_t>& v) {
    std::ostringstream out;
    out << "{";
    for (std::size_t i = 0; i < v.size(); ++i) {
        if (i > 0) {
            out << ", ";
        }
        out << v[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<std::int64_t>& x,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = unique_digits(x);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
