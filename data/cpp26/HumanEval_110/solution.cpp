#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// In this problem, you will implement a function that takes two vectors of
/// integers, and determines whether it is possible to perform an exchange of
/// elements between them to make `lst1` a vector of only even numbers.
///
/// There is no limit on the number of exchanged elements between `lst1` and
/// `lst2`.
///
/// If it is possible to exchange elements between `lst1` and `lst2` to make
/// all the elements of `lst1` even, return "YES". Otherwise, return "NO".
///
/// Examples:
///   exchange({1, 2, 3, 4}, {1, 2, 3, 4}) returns "YES"
///   exchange({1, 2, 3, 4}, {1, 5, 3, 4}) returns "NO"
///
/// It is assumed that the input vectors are non-empty.
std::string exchange(const std::vector<std::int64_t>& lst1, const std::vector<std::int64_t>& lst2) {
    const auto is_even = [](std::int64_t x) { return x % 2 == 0; };
    const auto is_odd = [](std::int64_t x) { return x % 2 != 0; };
    // Each odd element of lst1 must be swapped for an even element of lst2.
    const auto needed = std::ranges::count_if(lst1, is_odd);
    const auto available = std::ranges::count_if(lst2, is_even);
    return available >= needed ? "YES" : "NO";
}
