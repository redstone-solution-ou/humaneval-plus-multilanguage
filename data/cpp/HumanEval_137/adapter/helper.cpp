static std::string test_show(const std::optional<Value>& v) {
    if (!v) {
        return "nullopt";
    }
    std::ostringstream os;
    os.precision(17);
    if (const auto* i = std::get_if<std::int64_t>(&*v)) {
        os << "int64 " << *i;
    } else if (const auto* d = std::get_if<double>(&*v)) {
        os << "double " << *d;
    } else {
        os << "string \"" << std::get<std::string>(*v) << "\"";
    }
    return os.str();
}

static bool test_same(const std::optional<Value>& result, const std::optional<Value>& expected) {
    if (result.has_value() != expected.has_value()) {
        return false;
    }
    if (!expected) {
        return true;
    }
    if (result->index() != expected->index()) {
        return false;
    }
    if (const auto* e = std::get_if<double>(&*expected)) {
        const double r = std::get<double>(*result);
        if (r == *e || (std::isnan(r) && std::isnan(*e))) {
            return true;
        }
        if (!std::isfinite(r) || !std::isfinite(*e)) {
            return false;
        }
        return std::fabs(r - *e) <= 1e-06 + 1e-7 * std::fabs(*e);
    }
    return *result == *expected;
}

static void test_check(int c, const Value& a, const Value& b, const std::optional<Value>& expected) {
    const std::optional<Value> result = compare_one(a, b);
    if (!test_same(result, expected)) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
