static void test_check(int c, const std::vector<std::string>& operators,
                       const std::vector<std::int64_t>& operands,
                       std::int64_t expected) {
    const std::int64_t result = do_algebra(operators, operands);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected "
                  << expected << std::endl;
        std::exit(1);
    }
}
