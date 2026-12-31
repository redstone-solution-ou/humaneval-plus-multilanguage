static void test_check(int c, const std::string& a, const std::string& b, const std::string& expected) {
    const std::string result = string_xor(a, b);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
