static void test_check(int c, const std::vector<std::string>& strings, const std::string& expected) {
    const std::string result = concatenate(strings);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
