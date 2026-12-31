#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <utility>
#include <vector>

/// You are given 2-dimensional data as nested vectors, which is similar to a
/// matrix; however, unlike in a matrix, each row may contain a different number
/// of columns.
///
/// Given `lst` and an integer `x`, find all the integers equal to `x` in `lst`,
/// and return a vector of pairs, {{r1, c1}, {r2, c2}, ...}, such that each pair
/// is a coordinate (row, column), starting with 0.
///
/// Sort the coordinates by row in ascending order. Within the same row, sort
/// the coordinates by column in descending order.
///
/// Examples:
///   get_row({{1, 2, 3, 4, 5, 6},
///            {1, 2, 3, 4, 1, 6},
///            {1, 2, 3, 4, 5, 1}}, 1)
///       returns {{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}}
///   get_row({}, 1) returns {}
///   get_row({{}, {1}, {1, 2, 3}}, 3) returns {{2, 2}}
std::vector<std::pair<std::int64_t, std::int64_t>> get_row(
    const std::vector<std::vector<std::int64_t>>& lst, std::int64_t x) {
    std::vector<std::pair<std::int64_t, std::int64_t>> result;
    for (std::size_t row = 0; row < lst.size(); ++row) {
        for (std::size_t col = lst[row].size(); col-- > 0;) {
            if (lst[row][col] == x) {
                result.emplace_back(static_cast<std::int64_t>(row),
                                    static_cast<std::int64_t>(col));
            }
        }
    }
    return result;
}
