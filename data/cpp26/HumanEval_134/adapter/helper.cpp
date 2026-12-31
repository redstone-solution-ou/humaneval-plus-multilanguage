static void test_check(int c, const std::string& txt, bool expected) {
    const bool result = check_if_last_char_is_a_letter(txt);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
