using test_result = std::variant<std::vector<std::string>, std::int64_t>;

static std::string test_show(const test_result& value) {
    std::ostringstream out;
    if (std::holds_alternative<std::int64_t>(value)) {
        out << std::get<std::int64_t>(value);
    } else {
        const auto& words = std::get<std::vector<std::string>>(value);
        out << "{";
        for (std::size_t i = 0; i < words.size(); ++i) {
            if (i > 0) {
                out << ", ";
            }
            out << '"' << words[i] << '"';
        }
        out << "}";
    }
    return out.str();
}

static void test_check(int c, const std::string& txt, const test_result& expected) {
    const test_result result = split_words(txt);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
