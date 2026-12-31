static std::string test_show(const std::vector<std::string>& items) {
    std::string out = "{";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += "\"";
        out += items[i];
        out += "\"";
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::vector<std::string>& lst1, const std::vector<std::string>& lst2,
                       const std::vector<std::string>& expected) {
    try {
        const std::vector<std::string> result = total_match(lst1, lst2);
        if (result != expected) {
            std::cerr << "case " << c << ": got " << test_show(result)
                      << ", expected " << test_show(expected) << std::endl;
            std::exit(1);
        }
    } catch (const std::exception& e) {
        std::cerr << "case " << c << ": exception " << e.what()
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
