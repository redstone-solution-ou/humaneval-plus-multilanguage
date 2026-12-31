static void test_check(int c, const std::string& s0, const std::string& s1, bool expected) {
    const bool result = same_chars(s0, s1);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
