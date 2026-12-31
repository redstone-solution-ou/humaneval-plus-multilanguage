static void test_print(std::ostream& os, const std::vector<std::string>& items) {
    os << "{";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) os << ", ";
        os << '"' << items[i] << '"';
    }
    os << "}";
}

static void test_check(int c, const std::string& string, const std::vector<std::string>& expected) {
    const std::vector<std::string> result = all_prefixes(string);
    if (result != expected) {
        std::cerr << "case " << c << ": got ";
        test_print(std::cerr, result);
        std::cerr << ", expected ";
        test_print(std::cerr, expected);
        std::cerr << std::endl;
        std::exit(1);
    }
}
