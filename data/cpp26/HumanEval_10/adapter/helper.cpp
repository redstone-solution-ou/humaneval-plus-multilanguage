static void test_check(int c, const std::string& string, const std::string& expected) {
    const std::string result = make_palindrome(string);
    if (result != expected) {
        std::cerr << "case " << c << ": "
                  << std::format("got {:?}, expected {:?}", result, expected) << std::endl;
        std::exit(1);
    }
}
