static void test_check(int c, std::int64_t number, std::int64_t need, std::int64_t remaining,
                       const std::pair<std::int64_t, std::int64_t>& expected) {
    const std::pair<std::int64_t, std::int64_t> result = eat(number, need, remaining);
    if (result != expected) {
        std::cerr << "case " << c << ": got {" << result.first << ", " << result.second
                  << "}, expected {" << expected.first << ", " << expected.second << "}" << std::endl;
        std::exit(1);
    }
}
