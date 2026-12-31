static void test_check(int c, std::int64_t n, const std::string& expected) {
    const std::string result = string_sequence(n);
    if (result != expected) {
        std::cerr << "case " << c << ": string_sequence(" << n << ") returned \"" << result
                  << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
