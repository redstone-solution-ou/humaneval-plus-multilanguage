static void test_check(int c, const std::string& s, const std::string& chars,
                       const std::tuple<std::string, bool>& expected) {
    const std::tuple<std::string, bool> result = reverse_delete(s, chars);
    if (result != expected) {
        std::cerr << "case " << c << ": got (\"" << std::get<0>(result) << "\", "
                  << (std::get<1>(result) ? "true" : "false") << "), expected (\""
                  << std::get<0>(expected) << "\", "
                  << (std::get<1>(expected) ? "true" : "false") << ")" << std::endl;
        std::exit(1);
    }
}
