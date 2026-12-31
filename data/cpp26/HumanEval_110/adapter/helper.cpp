static void test_check(int c, const std::vector<std::int64_t>& lst1, const std::vector<std::int64_t>& lst2, const std::string& expected) {
    // Qualified call, so that std::exchange is never considered.
    const std::string result = ::exchange(lst1, lst2);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
