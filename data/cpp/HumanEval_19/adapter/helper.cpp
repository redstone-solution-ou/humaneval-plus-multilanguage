static void test_check(int c, const std::string& numbers, const std::string& expected) {
    const std::string result = sort_numbers(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
