static std::string test_show(const std::vector<std::int64_t>& values) {
    std::ostringstream out;
    out << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) out << ", ";
        out << values[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<std::int64_t>& arr,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = sort_array(arr);
    if (result != expected) {
        std::cerr << "case " << c << ": sort_array(" << test_show(arr)
                  << ") returned " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
