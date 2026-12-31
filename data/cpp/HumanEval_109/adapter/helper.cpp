static void test_check(int c, const std::vector<std::int64_t>& arr, bool expected) {
    const bool result = move_one_ball(arr);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
