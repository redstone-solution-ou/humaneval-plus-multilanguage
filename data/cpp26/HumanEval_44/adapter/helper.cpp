static void test_check(int c, std::int64_t x, std::int64_t base, const std::string& expected) {
    const std::string result = change_base(x, base);
    if (result != expected) {
        std::cerr << "case " << c << ": change_base(" << x << ", " << base << ") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
