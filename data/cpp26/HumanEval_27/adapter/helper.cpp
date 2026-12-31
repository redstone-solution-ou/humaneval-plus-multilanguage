static void test_check(int c, const std::string& string, const std::string& expected) {
    const std::string result = flip_case(string);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
