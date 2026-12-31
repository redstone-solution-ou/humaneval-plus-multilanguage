static void test_check(int c, const std::string& num, std::int64_t expected) {
    const std::int64_t result = hex_key(num);
    if (result != expected) {
        std::cerr << "case " << c << ": result " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
