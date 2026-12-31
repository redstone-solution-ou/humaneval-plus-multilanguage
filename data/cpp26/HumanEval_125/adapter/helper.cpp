using test_result = std::variant<std::vector<std::string>, std::int64_t>;

static std::string test_show(const test_result& value) {
    if (const auto* count = std::get_if<std::int64_t>(&value)) {
        return std::to_string(*count);
    }
    std::ostringstream out;
    out << "[";
    bool first = true;
    for (const std::string& word : std::get<std::vector<std::string>>(value)) {
        if (!first) {
            out << ", ";
        }
        first = false;
        out << '"' << word << '"';
    }
    out << "]";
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
