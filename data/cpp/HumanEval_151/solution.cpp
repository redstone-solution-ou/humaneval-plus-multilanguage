#include <cstdint>
#include <stdexcept>
#include <variant>
#include <vector>

/// Returns the sum of the squares of the odd integers in `numbers`.
///
/// Negative numbers and numbers that are not integers are ignored. An element
/// counts as an integer only if it holds a `std::int64_t`: an element that
/// holds a `double` is always ignored, even if its value is whole (e.g. 3.0).
///
/// If `numbers` is empty, returns 0.
///
/// Examples (the literals without a decimal point are `std::int64_t` values):
///   double_the_difference({1, 3, 2, 0}) == 10  // 1 + 9 + 0 + 0
///   double_the_difference({-1, -2, 0}) == 0
///   double_the_difference({9, -2}) == 81
///   double_the_difference({0}) == 0
std::int64_t double_the_difference(const std::vector<std::variant<std::int64_t, double>>& numbers) {
    std::int64_t sum = 0;
    for (const auto& number : numbers) {
        if (const auto* value = std::get_if<std::int64_t>(&number)) {
            if (*value > 0 && *value % 2 != 0) {
                sum += *value * *value;
            }
        }
    }
    return sum;
}
