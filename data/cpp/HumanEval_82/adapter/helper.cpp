static void test_check(int c, const std::string& text, bool expected) {
    const bool result = prime_length(text);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << std::boolalpha << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
