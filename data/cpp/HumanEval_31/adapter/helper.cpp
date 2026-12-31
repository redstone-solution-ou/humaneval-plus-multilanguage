static void test_check(int c, std::int64_t n, bool expected) {
    const bool result = is_prime(n);
    if (result != expected) {
        std::cerr << "case " << c << ": is_prime(" << n << ") returned "
                  << (result ? "true" : "false") << ", expected "
                  << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
