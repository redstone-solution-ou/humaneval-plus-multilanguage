#include <limits>
#include <type_traits>

static std::string test_show(const std::optional<Value>& value) {
    if (!value) {
        return "nullopt";
    }
    return std::visit(
        [](const auto& v) -> std::string {
            using T = std::decay_t<decltype(v)>;
            if constexpr (std::is_same_v<T, std::string>) {
                return "string \"" + v + "\"";
            } else if constexpr (std::is_same_v<T, double>) {
                return std::format("double {}", v);
            } else {
                return std::format("int64 {}", v);
            }
        },
        *value);
}

static bool test_close(double result, double expected) {
    if (result == expected) {
        return true;
    }
    if (std::isnan(result) && std::isnan(expected)) {
        return true;
    }
    if (!std::isfinite(result) || !std::isfinite(expected)) {
        return false;
    }
    return std::abs(result - expected) <= 1e-06 + 1e-7 * std::abs(expected);
}

static bool test_equal(const std::optional<Value>& result, const std::optional<Value>& expected) {
    if (result.has_value() != expected.has_value()) {
        return false;
    }
    if (!expected) {
        return true;
    }
    if (result->index() != expected->index()) {
        return false;
    }
    if (const double* e = std::get_if<double>(&*expected)) {
        return test_close(std::get<double>(*result), *e);
    }
    return *result == *expected;
}

static void test_check(int c, const Value& a, const Value& b, const std::optional<Value>& expected) {
    const std::optional<Value> result = compare_one(a, b);
    if (!test_equal(result, expected)) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
