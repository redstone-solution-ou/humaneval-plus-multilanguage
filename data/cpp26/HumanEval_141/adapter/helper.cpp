static void test_check(int c, const std::string& file_name, const std::string& expected) {
    const std::string result = file_name_check(file_name);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
