static void test_check(int c, const std::vector<std::int64_t>& operations, bool expected) {
    const bool result = below_zero(operations);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
