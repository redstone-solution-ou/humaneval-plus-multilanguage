static std::string test_show(const std::vector<std::string>& values) {
    std::string out = "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += "\"" + values[i] + "\"";
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::string& paren_string,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = separate_paren_groups(paren_string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
