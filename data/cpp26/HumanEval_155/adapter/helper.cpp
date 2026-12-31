static void test_check(int c, std::int64_t num, const std::pair<int, int>& expected) {
    const std::pair<int, int> result = even_odd_count(num);
    if (result != expected) {
        std::cerr << "case " << c << ": even_odd_count(" << num << ") returned ("
                  << result.first << ", " << result.second << "), expected ("
                  << expected.first << ", " << expected.second << ")" << std::endl;
        std::exit(1);
    }
}
