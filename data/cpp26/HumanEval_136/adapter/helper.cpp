using test_result_t = std::tuple<std::optional<std::int64_t>, std::optional<std::int64_t>>;

static std::string test_show(const std::optional<std::int64_t>& value) {
    return value ? std::to_string(*value) : std::string("nullopt");
}

static std::string test_show(const test_result_t& value) {
    return "(" + test_show(std::get<0>(value)) + ", " + test_show(std::get<1>(value)) + ")";
}

static void test_check(int c, const std::vector<std::int64_t>& lst, const test_result_t& expected) {
    const test_result_t result = largest_smallest_integers(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
