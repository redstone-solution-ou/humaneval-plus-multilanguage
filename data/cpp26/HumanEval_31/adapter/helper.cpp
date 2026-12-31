static void test_check(int c, std::int64_t n, bool expected) {
    const bool result = is_prime(n);
    if (result != expected) {
        std::println(stderr, "case {}: is_prime({}) returned {}, expected {}", c, n, result, expected);
        std::exit(1);
    }
}
