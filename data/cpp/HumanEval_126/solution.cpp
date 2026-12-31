#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a list of numbers, returns whether or not they are sorted in
/// ascending order. If the list has more than 1 duplicate of the same
/// number, returns false. Assume no negative numbers and only integers.
///
/// Examples:
///   is_sorted({5}) => true
///   is_sorted({1, 2, 3, 4, 5}) => true
///   is_sorted({1, 3, 2, 4, 5}) => false
///   is_sorted({1, 2, 3, 4, 5, 6}) => true
///   is_sorted({1, 2, 3, 4, 5, 6, 7}) => true
///   is_sorted({1, 3, 2, 4, 5, 6, 7}) => false
///   is_sorted({1, 2, 2, 3, 3, 4}) => true
///   is_sorted({1, 2, 2, 2, 3, 4}) => false
bool is_sorted(const std::vector<std::int64_t>& lst) {
    for (std::size_t i = 1; i < lst.size(); ++i) {
        if (lst[i] < lst[i - 1]) {
            return false;
        }
        // The prefix is sorted, so equal numbers are adjacent.
        if (i >= 2 && lst[i] == lst[i - 2]) {
            return false;
        }
    }
    return true;
}
