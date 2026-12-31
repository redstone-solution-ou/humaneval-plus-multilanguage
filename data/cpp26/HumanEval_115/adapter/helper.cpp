static void test_check(int c, const std::vector<std::vector<std::int64_t>>& grid, std::int64_t capacity, std::int64_t expected) {
    const std::int64_t result = max_fill(grid, capacity);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
