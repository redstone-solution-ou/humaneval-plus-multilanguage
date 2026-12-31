#include <cstdint>
#include <ranges>
#include <stdexcept>
#include <tuple>
#include <vector>

/// You are given 2-dimensional data as a vector of rows, which is similar to
/// a matrix; however, unlike in a matrix, each row may contain a different
/// number of columns.
///
/// Given `lst` and an integer `x`, find all the occurrences of `x` in the data,
/// and return a vector of tuples, {{x1, y1}, {x2, y2}, ...}, such that each
/// tuple is a coordinate (row, column), with both indices starting at 0.
///
/// Sort the coordinates by row in ascending order, and sort the coordinates
/// that are in the same row by column in descending order.
///
/// Examples:
///   get_row({
///       {1, 2, 3, 4, 5, 6},
///       {1, 2, 3, 4, 1, 6},
///       {1, 2, 3, 4, 5, 1}
///   }, 1)  // returns {{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}}
///   get_row({}, 1)  // returns {}
///   get_row({{}, {1}, {1, 2, 3}}, 3)  // returns {{2, 2}}
std::vector<std::tuple<std::int64_t, std::int64_t>> get_row(const std::vector<std::vector<std::int64_t>>& lst, std::int64_t x)
{
    std::vector<std::tuple<std::int64_t, std::int64_t>> result;
    for (const auto [row, values] : lst | std::views::enumerate) {
        for (const auto [col, value] : values | std::views::enumerate | std::views::reverse) {
            if (value == x) {
                result.emplace_back(row, col);
            }
        }
    }
    return result;
}
