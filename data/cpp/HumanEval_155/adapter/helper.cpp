static void test_check(int c, std::int64_t num, const std::tuple<int, int>& expected) {
    const std::tuple<int, int> result = even_odd_count(num);
    if (result != expected) {
        std::cerr << "case " << c << ": got (" << std::get<0>(result) << ", "
                  << std::get<1>(result) << "), expected (" << std::get<0>(expected)
                  << ", " << std::get<1>(expected) << ")" << std::endl;
        std::exit(1);
    }
}
