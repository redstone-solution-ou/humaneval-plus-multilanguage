static std::string test_show(const std::optional<std::int64_t>& value) {
    return value.has_value() ? std::to_string(*value) : std::string("nullopt");
}

static void test_check(int c, const std::vector<std::int64_t>& arr,
                       const std::optional<std::int64_t>& expected) {
    const std::optional<std::int64_t> result = prod_signs(arr);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
