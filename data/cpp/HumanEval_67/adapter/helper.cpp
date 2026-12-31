static void test_check(int c, const std::string& s, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = fruit_distribution(s, n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
