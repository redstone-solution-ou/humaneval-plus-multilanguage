static void test_print(const std::vector<std::int64_t>& values) {
    std::cerr << "[";
    for (std::size_t i = 0; i < values.size(); ++i) {
        std::cerr << (i == 0 ? "" : ", ") << values[i];
    }
    std::cerr << "]";
}

static void test_check(int c, const std::vector<std::vector<std::int64_t>>& grid, std::int64_t k,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = min_path(grid, k);
    if (result != expected) {
        std::cerr << "case " << c << ": got ";
        test_print(result);
        std::cerr << ", expected ";
        test_print(expected);
        std::cerr << std::endl;
        std::exit(1);
    }
}
