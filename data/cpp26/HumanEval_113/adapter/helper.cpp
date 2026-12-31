static std::string test_show(const std::vector<std::string>& v) {
    std::string out = "{";
    for (std::size_t i = 0; i < v.size(); ++i) {
        if (i > 0) out += ", ";
        out += '"';
        out += v[i];
        out += '"';
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::vector<std::string>& lst,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = odd_count(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
