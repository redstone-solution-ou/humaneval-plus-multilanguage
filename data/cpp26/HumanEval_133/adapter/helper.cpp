static void test_check(int c, const std::vector<double>& numbers, std::int64_t expected) {
    const std::int64_t result = sum_squares(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
