static void test_check(int c, const std::string& text, const std::string& expected) {
    const std::string result = flip_case(text);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \""
                  << expected << "\"" << std::endl;
        std::exit(1);
    }
}
