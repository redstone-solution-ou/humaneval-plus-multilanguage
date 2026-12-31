static void test_check(int c, std::int64_t a, bool expected) {
    const bool result = is_multiply_prime(a);
    if (result != expected) {
        std::cerr << "case " << c << ": is_multiply_prime(" << a << ") returned "
                  << (result ? "true" : "false") << ", expected "
                  << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
