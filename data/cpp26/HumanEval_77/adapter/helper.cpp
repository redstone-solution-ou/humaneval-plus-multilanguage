static void test_check(int c, std::int64_t a, bool expected) {
    const bool result = is_cube(a);
    if (result != expected) {
        std::println(stderr, "case {}: is_cube({}) returned {}, expected {}", c, a, result, expected);
        std::exit(1);
    }
}
