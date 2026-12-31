static void test_check(int c, const std::string& sentence, const std::string& expected) {
    const std::string result = words_in_sentence(sentence);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
