static void test_check(int c, const std::string& s, const std::string& expected) {
    const std::string result = decode_cyclic(s);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
