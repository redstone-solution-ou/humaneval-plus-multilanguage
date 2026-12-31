static void test_check(int c, const std::string& s, std::int64_t expected) {
    const std::int64_t result = vowels_count(s);
    if (result != expected) {
        std::cerr << "case " << c << ": vowels_count returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
