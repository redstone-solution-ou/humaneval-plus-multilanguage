static std::string test_show(const std::pair<std::string, bool>& value) {
    return "{\"" + value.first + "\", " + (value.second ? "true" : "false") + "}";
}

static void test_check(int c, const std::string& s, const std::string& chars,
                       const std::pair<std::string, bool>& expected) {
    const std::pair<std::string, bool> result = reverse_delete(s, chars);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
