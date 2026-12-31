#include <ranges>
#include <stdexcept>
#include <vector>

/// Returns a vector with the elements of `l` incremented by 1.
///
/// Examples:
///   incr_list({1, 2, 3}) returns {2, 3, 4}
///   incr_list({5, 3, 5, 2, 3, 3, 9, 0, 123}) returns {6, 4, 6, 3, 4, 4, 10, 1, 124}
std::vector<double> incr_list(const std::vector<double>& l) {
    return l | std::views::transform([](double x) { return x + 1.0; })
             | std::ranges::to<std::vector>();
}
