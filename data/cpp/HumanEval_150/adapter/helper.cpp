static void test_check(int c, std::int64_t n, std::int64_t x, std::int64_t y, std::int64_t expected) {
    const std::int64_t result = x_or_y(n, x, y);
    if (result != expected) {
        std::cerr << "case " << c << ": x_or_y(" << n << ", " << x << ", " << y
                  << ") returned " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
