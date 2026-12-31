static void test_check(int c, const std::string& s, const std::string& expected) {
    const std::string result = anti_shuffle(s);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"\n";
        std::exit(1);
    }
}
