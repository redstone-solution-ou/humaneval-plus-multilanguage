#include <algorithm>
#include <cmath>
#include <functional>
#include <vector>

/// For a given list of input numbers, calculate the Mean Absolute Deviation
/// around the mean of this dataset.
///
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (the mean in this case):
///
///     MAD = average | x - x_mean |
///
/// Example:
///     mean_absolute_deviation({1.0, 2.0, 3.0, 4.0}) == 1.0
double mean_absolute_deviation(const std::vector<double>& numbers) {
    if (numbers.empty()) {
        return 0.0;
    }
    const auto count = static_cast<double>(numbers.size());
    const double mean = std::ranges::fold_left(numbers, 0.0, std::plus<>{}) / count;
    const double total = std::ranges::fold_left(
        numbers, 0.0, [mean](double acc, double x) { return acc + std::abs(x - mean); });
    return total / count;
}
