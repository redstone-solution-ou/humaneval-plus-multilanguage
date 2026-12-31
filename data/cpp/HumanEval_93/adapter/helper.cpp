static void test_check(int c, const std::string& message, const std::string& expected) {
    const std::string result = encode(message);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
