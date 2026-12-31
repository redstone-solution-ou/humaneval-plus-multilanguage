using test_result_t = std::pair<std::optional<std::int64_t>, std::optional<std::int64_t>>;

static std::string test_show_optional(const std::optional<std::int64_t>& v) {
    return v ? std::to_string(*v) : std::string("nullopt");
}

static std::string test_show(const test_result_t& r) {
    return "(" + test_show_optional(r.first) + ", " + test_show_optional(r.second) + ")";
}

static void test_check(int c, const std::vector<std::int64_t>& lst, const test_result_t& expected) {
    const test_result_t result = largest_smallest_integers(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
