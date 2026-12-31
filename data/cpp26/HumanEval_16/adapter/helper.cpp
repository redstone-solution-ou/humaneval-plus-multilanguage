static void test_check(int c, const std::string& string, std::int64_t expected) {
    const std::int64_t result = count_distinct_characters(string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
