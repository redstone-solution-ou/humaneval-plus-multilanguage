static std::string test_show(const std::vector<std::tuple<std::int64_t, std::int64_t>>& items)
{
    std::string out = "{";
    for (bool first = true; const auto& [row, col] : items) {
        if (!first) {
            out += ", ";
        }
        first = false;
        out += std::format("{{{}, {}}}", row, col);
    }
    out += "}";
    return out;
}

static void test_check(int c,
                       const std::vector<std::vector<std::int64_t>>& lst,
                       std::int64_t x,
                       const std::vector<std::tuple<std::int64_t, std::int64_t>>& expected)
{
    const std::vector<std::tuple<std::int64_t, std::int64_t>> result = get_row(lst, x);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
