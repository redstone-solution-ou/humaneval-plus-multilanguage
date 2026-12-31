static void test_check(int c, std::int64_t n, std::int64_t p, std::int64_t expected) {
    const std::int64_t result = modp(n, p);
    if (result != expected) {
        std::cerr << "case " << c << ": modp(" << n << ", " << p << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
