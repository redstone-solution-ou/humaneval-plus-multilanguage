static void test_check(int c, const std::vector<double>& numbers, double threshold, bool expected) {
    const bool result = has_close_elements(numbers, threshold);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
