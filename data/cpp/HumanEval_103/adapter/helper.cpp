using test_result = std::variant<std::string, std::int64_t>;

static std::string test_show(const test_result& value) {
    if (std::holds_alternative<std::string>(value)) {
        return "\"" + std::get<std::string>(value) + "\"";
    }
    return std::to_string(std::get<std::int64_t>(value));
}

static void test_compare(int c, std::int64_t n, std::int64_t m, const test_result& expected) {
    const test_result result = rounded_avg(n, m);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void test_check(int c, std::int64_t n, std::int64_t m, const std::string& expected) {
    test_compare(c, n, m, test_result(std::in_place_type<std::string>, expected));
}

static void test_check(int c, std::int64_t n, std::int64_t m, std::int64_t expected) {
    test_compare(c, n, m, test_result(std::in_place_type<std::int64_t>, expected));
}
