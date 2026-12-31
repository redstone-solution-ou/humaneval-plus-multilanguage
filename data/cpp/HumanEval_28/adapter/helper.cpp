static void test_check(int c, const std::vector<std::string>& strings, const std::string& expected) {
    std::string result;
    try {
        result = concatenate(strings);
    } catch (const std::exception& e) {
        std::cerr << "case " << c << ": exception: " << e.what()
                  << ", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result
                  << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
