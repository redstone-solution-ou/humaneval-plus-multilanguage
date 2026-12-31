static void test_check(int c, const std::string& s, bool expected) {
    const bool result = is_happy(s);
    if (result != expected) {
        std::cerr << "case " << c << ": is_happy returned " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
