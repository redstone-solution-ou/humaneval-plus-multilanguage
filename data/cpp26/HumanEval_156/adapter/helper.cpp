static void test_check(int c, std::int64_t number, const std::string& expected) {
    const std::string result = int_to_mini_roman(number);
    if (result != expected) {
        std::cerr << "case " << c << ": int_to_mini_roman(" << number << ") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
