static std::string test_show(const std::vector<std::string>& words) {
    std::string out = "{";
    for (std::size_t i = 0; i < words.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += "\"" + words[i] + "\"";
    }
    return out + "}";
}

static void test_check(int c, const std::string& s, const std::vector<std::string>& expected) {
    const std::vector<std::string> result = words_string(s);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
