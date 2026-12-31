static std::string test_show(const std::optional<std::string>& value) {
    return value ? "\"" + *value + "\"" : std::string("nullopt");
}

static void test_check(int c, const std::string& text, const std::optional<std::string>& expected) {
    const std::optional<std::string> result = string_to_md5(text);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
