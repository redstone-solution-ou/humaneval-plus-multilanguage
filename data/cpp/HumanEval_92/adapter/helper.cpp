static void test_check(int c,
                       const std::variant<std::int64_t, double>& x,
                       const std::variant<std::int64_t, double>& y,
                       const std::variant<std::int64_t, double>& z,
                       bool expected) {
    const bool result = any_int(x, y, z);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
