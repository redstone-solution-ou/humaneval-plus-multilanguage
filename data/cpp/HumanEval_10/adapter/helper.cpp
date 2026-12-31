static void test_check(int c, const std::string& str, const std::string& expected) {
    const std::string result = make_palindrome(str);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
