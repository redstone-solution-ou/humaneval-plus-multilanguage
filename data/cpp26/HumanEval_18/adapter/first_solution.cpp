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
    std::int64_t times = 0;
    for (std::size_t pos = string.find(substring);
         pos != std::string_view::npos;
         pos = string.find(substring, pos + 1)) {
        ++times;
    }
    return times;
}
