static void test_check(int c, std::int64_t n, bool expected) {
    const bool result = is_equal_to_sum_even(n);
    if (result != expected) {
        std::cerr << "case " << c << ": is_equal_to_sum_even(" << n << ") returned "
                  << (result ? "true" : "false") << ", expected "
                  << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
