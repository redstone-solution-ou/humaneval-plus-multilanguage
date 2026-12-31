static void test_check(int c, const std::vector<std::int64_t>& arr, std::int64_t k, std::int64_t expected) {
    const std::int64_t result = add_elements(arr, k);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
