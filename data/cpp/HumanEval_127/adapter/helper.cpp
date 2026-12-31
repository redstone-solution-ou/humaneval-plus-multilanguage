static void test_check(int c,
                       const std::pair<std::int64_t, std::int64_t>& interval1,
                       const std::pair<std::int64_t, std::int64_t>& interval2,
                       const std::string& expected) {
    const std::string result = intersection(interval1, interval2);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result
                  << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
