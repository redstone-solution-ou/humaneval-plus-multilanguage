#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// Determines whether it is possible to exchange elements between two lists of
/// numbers so that `lst1` becomes a list of only even numbers.
///
/// There is no limit on the number of elements exchanged between `lst1` and
/// `lst2`.
///
/// Returns "YES" if elements can be exchanged between `lst1` and `lst2` to make
/// all the elements of `lst1` even, and "NO" otherwise.
///
/// Examples:
///   exchange({1, 2, 3, 4}, {1, 2, 3, 4}) returns "YES"
///   exchange({1, 2, 3, 4}, {1, 5, 3, 4}) returns "NO"
///
/// It is assumed that the input lists are non-empty.
std::string exchange(const std::vector<std::int64_t>& lst1, const std::vector<std::int64_t>& lst2) {
    std::size_t evens = 0;
    for (std::int64_t x : lst1) {
        if (x % 2 == 0) {
            ++evens;
        }
    }
    for (std::int64_t x : lst2) {
        if (x % 2 == 0) {
            ++evens;
        }
    }
    return evens >= lst1.size() ? "YES" : "NO";
}
