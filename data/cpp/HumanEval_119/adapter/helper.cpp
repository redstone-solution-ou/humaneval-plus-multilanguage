static void test_check(int c, const std::vector<std::string>& lst, const std::string& expected) {
    const std::string result = match_parens(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
