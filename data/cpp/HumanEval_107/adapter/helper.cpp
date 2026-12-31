static void test_check(int c, std::int64_t n, const std::pair<std::int64_t, std::int64_t>& expected) {
    const std::pair<std::int64_t, std::int64_t> result = even_odd_palindrome(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got {" << result.first << ", " << result.second
                  << "}, expected {" << expected.first << ", " << expected.second << "}" << std::endl;
        std::exit(1);
    }
}
