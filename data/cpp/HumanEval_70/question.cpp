#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the integers of `lst` in "strange" order.
///
/// Strange sorting starts with the minimum value, then takes the maximum of
/// the remaining integers, then the minimum of the remaining ones, and so on.
///
/// Examples:
///   strange_sort_list({1, 2, 3, 4}) returns {1, 4, 2, 3}
///   strange_sort_list({5, 5, 5, 5}) returns {5, 5, 5, 5}
///   strange_sort_list({}) returns {}
std::vector<std::int64_t> strange_sort_list(std::vector<std::int64_t> lst) {
    throw std::logic_error("not implemented");
}
