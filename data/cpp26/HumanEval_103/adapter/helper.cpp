static std::string test_show(const std::variant<std::int64_t, std::string>& value) {
    if (const auto* text = std::get_if<std::string>(&value)) {
        return "\"" + *text + "\"";
    }
    return std::to_string(std::get<std::int64_t>(value));
}

static void test_check(int c, std::int64_t n, std::int64_t m,
                       const std::variant<std::int64_t, std::string>& expected) {
    const std::variant<std::int64_t, std::string> result = rounded_avg(n, m);
    if (result != expected) {
        std::cerr << "case " << c << ": rounded_avg(" << n << ", " << m << ") returned "
                  << test_show(result) << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
