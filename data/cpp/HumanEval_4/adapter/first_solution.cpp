#include <cmath>
#include <stdexcept>
#include <vector>

/// Calculates the Mean Absolute Deviation of a list of numbers around the
/// mean of this dataset.
///
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (the mean in this case):
///
///     MAD = average | x - x_mean |
///
/// Example:
///     mean_absolute_deviation({1.0, 2.0, 3.0, 4.0})  // returns 1.0
double mean_absolute_deviation(const std::vector<double>& numbers) {
    if (numbers.empty()) {
        return 0.0;
    }
    const double count = static_cast<double>(numbers.size());

    double sum = 0.0;
    for (double x : numbers) {
        sum += x;
    }
    const double mean = sum / count;

    double total_deviation = 0.0;
    for (double x : numbers) {
        total_deviation += std::abs(x - mean);
    }
    return total_deviation / count;
}
