static void test_check(int c, const std::string& s, std::int64_t expected) {
    const std::int64_t result = count_upper(s);
    if (result != expected) {
        std::cerr << "case " << c << ": count_upper returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
