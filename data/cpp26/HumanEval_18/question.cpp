#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

/// Find how many times a given substring can be found in the original string.
/// Count overlapping cases.
///
/// Examples:
///   how_many_times("", "a") == 0
///   how_many_times("aaa", "a") == 3
///   how_many_times("aaaa", "aa") == 3
std::int64_t how_many_times(std::string_view string, std::string_view substring) {
    throw std::logic_error("not implemented");
}
