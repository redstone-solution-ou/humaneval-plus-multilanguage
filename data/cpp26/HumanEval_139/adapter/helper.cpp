static void test_check(int c, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = special_factorial(n);
    if (result != expected) {
        std::cerr << "case " << c << ": special_factorial(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
