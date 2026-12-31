static void test_check(int c, const std::string& a, const std::string& b, bool expected) {
    const bool result = cycpattern_check(a, b);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
