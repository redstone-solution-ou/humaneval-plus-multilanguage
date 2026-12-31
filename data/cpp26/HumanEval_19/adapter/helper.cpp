static void test_check(int c, const std::string& numbers, const std::string& expected) {
    const std::string result = sort_numbers(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": sort_numbers(\"" << numbers << "\") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
