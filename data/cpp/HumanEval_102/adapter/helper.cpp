static void test_check(int c, std::int64_t x, std::int64_t y, std::int64_t expected) {
    const std::int64_t result = choose_num(x, y);
    if (result != expected) {
        std::cerr << "case " << c << ": choose_num(" << x << ", " << y << ") returned "
                  << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
