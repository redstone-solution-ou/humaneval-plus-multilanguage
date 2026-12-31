static void test_check(int c, const std::vector<std::int64_t>& numbers, bool expected) {
    const bool result = triples_sum_to_zero(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << std::boolalpha << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
