static void test_check(int c, const std::string& text, bool expected) {
    const bool result = is_palindrome(text);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
