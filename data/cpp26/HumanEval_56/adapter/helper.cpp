static void test_check(int c, const std::string& brackets, bool expected) {
    const bool result = correct_bracketing(brackets);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
