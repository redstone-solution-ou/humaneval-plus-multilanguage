static std::string test_show(const std::map<std::string, std::int64_t>& m) {
    std::ostringstream out;
    out << "{";
    bool first = true;
    for (const auto& [key, value] : m) {
        if (!first) {
            out << ", ";
        }
        first = false;
        out << "\"" << key << "\": " << value;
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::string& test,
                       const std::map<std::string, std::int64_t>& expected) {
    const std::map<std::string, std::int64_t> result = histogram(test);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
