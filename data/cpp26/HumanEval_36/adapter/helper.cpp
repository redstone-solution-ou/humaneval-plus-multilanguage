static void test_check(int c, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = fizz_buzz(n);
    if (result != expected) {
        std::cerr << "case " << c << ": fizz_buzz(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
