static std::string test_show(const std::vector<std::string>& items) {
    std::string out = "{";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += "\"" + items[i] + "\"";
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::string& planet1, const std::string& planet2,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = bf(planet1, planet2);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
