static void test_check(int c, const std::string& class_name, const std::vector<std::string>& extensions, const std::string& expected) {
    const std::string result = strongest_extension(class_name, extensions);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}
