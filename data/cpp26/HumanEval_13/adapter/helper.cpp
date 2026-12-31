static void test_check(int c, std::int64_t a, std::int64_t b, std::int64_t expected) {
    const std::int64_t result = greatest_common_divisor(a, b);
    if (result != expected) {
        std::cerr << "case " << c << ": greatest_common_divisor(" << a << ", " << b
                  << ") returned " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
