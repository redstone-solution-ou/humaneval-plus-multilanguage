static void test_check(int c, const std::string& x, const std::string& n, bool expected) {
    const bool result = simplify(x, n);
    if (result != expected) {
        std::println(stderr, "case {}: got {}, expected {}", c, result, expected);
        std::exit(1);
    }
}
