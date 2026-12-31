static void test_check(int c, const std::vector<std::string>& words, const std::string& expected) {
    const std::string result = find_max(words);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
