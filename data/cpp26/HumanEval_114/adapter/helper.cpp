static void test_check(int c, const std::vector<std::int64_t>& nums, std::int64_t expected) {
    const std::int64_t result = min_sub_array_sum(nums);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
