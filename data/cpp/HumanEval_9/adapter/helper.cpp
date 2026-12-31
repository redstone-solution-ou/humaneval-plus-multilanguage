static std::string test_repr(const std::vector<std::int64_t>& values) {
    std::ostringstream out;
    out << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) out << ", ";
        out << values[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<std::int64_t>& numbers,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = rolling_max(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_repr(result)
                  << ", expected " << test_repr(expected) << std::endl;
        std::exit(1);
    }
}
