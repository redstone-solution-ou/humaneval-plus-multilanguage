#include <cstdint>
#include <optional>
#include <stdexcept>
#include <utility>
#include <vector>

/// Returns a pair (a, b), where `a` is the largest of the negative integers
/// and `b` is the smallest of the positive integers in `lst`.
/// If there are no negative or no positive integers, the corresponding
/// element is std::nullopt.
///
/// Examples:
///   largest_smallest_integers({2, 4, 1, 3, 5, 7}) returns {std::nullopt, 1}
///   largest_smallest_integers({}) returns {std::nullopt, std::nullopt}
///   largest_smallest_integers({0}) returns {std::nullopt, std::nullopt}
std::pair<std::optional<std::int64_t>, std::optional<std::int64_t>> largest_smallest_integers(const std::vector<std::int64_t>& lst) {
    throw std::logic_error("not implemented");
}
