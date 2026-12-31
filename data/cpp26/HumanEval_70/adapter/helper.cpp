static std::string test_format(const std::vector<std::int64_t>& values) {
    std::string text = "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            text += ", ";
        }
        text += std::to_string(values[i]);
    }
    text += "}";
    return text;
}

static void test_check(int c, const std::vector<std::int64_t>& lst,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = strange_sort_list(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": strange_sort_list(" << test_format(lst)
                  << ") returned " << test_format(result) << ", expected "
                  << test_format(expected) << std::endl;
        std::exit(1);
    }
}
