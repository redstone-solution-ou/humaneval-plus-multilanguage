static void test_check(int c, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = starts_one_ends(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
