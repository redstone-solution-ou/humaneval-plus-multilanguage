static void test_check(int c, const std::vector<std::int64_t>& l, bool expected) {
    const bool result = monotonic(l);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
