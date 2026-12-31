static void test_check(int c, std::int64_t x, std::int64_t shift, const std::string& expected) {
    const std::string result = circular_shift(x, shift);
    if (result != expected) {
        std::cerr << "case " << c << ": circular_shift(" << x << ", " << shift
                  << ") returned \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
