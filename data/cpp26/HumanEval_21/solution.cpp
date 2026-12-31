#include <algorithm>
#include <ranges>
#include <vector>

/// Given a vector of numbers (of at least two elements), apply a linear
/// transform to that vector, such that the smallest number will become 0 and
/// the largest will become 1.
///
/// Example:
///   rescale_to_unit({1.0, 2.0, 3.0, 4.0, 5.0})
///   // returns {0.0, 0.25, 0.5, 0.75, 1.0}
std::vector<double> rescale_to_unit(const std::vector<double>& numbers) {
    const auto [lo, hi] = std::ranges::minmax(numbers);
    return numbers
        | std::views::transform([lo, hi](double x) { return (x - lo) / (hi - lo); })
        | std::ranges::to<std::vector<double>>();
}
