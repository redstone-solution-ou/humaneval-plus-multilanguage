static void test_check(int c, std::int64_t x, std::int64_t n, bool expected) {
    const bool result = is_simple_power(x, n);
    if (result != expected) {
        std::cerr << "case " << c << ": is_simple_power(" << x << ", " << n << ") returned "
                  << std::boolalpha << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
