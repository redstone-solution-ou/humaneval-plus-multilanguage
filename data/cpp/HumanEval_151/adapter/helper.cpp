static void test_check(int c, const std::vector<std::variant<std::int64_t, double>>& numbers, std::int64_t expected) {
    const std::int64_t result = double_the_difference(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
