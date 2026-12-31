static std::string test_format(const std::vector<std::int64_t>& values) {
    std::ostringstream out;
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

static void test_check(int c, const std::string& paren_string,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = parse_nested_parens(paren_string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_format(result)
                  << ", expected " << test_format(expected) << std::endl;
        std::exit(1);
    }
}
