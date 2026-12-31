static void test_check(int c, const std::string& str, const std::string& substring,
                       std::int64_t expected) {
    const std::int64_t result = how_many_times(str, substring);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
