#include <cstdint>
#include <stdexcept>
#include <string>

/// Find how many times a given substring can be found in the original string.
/// Count overlapping cases.
///
/// Examples:
///   how_many_times("", "a")      // returns 0
///   how_many_times("aaa", "a")   // returns 3
///   how_many_times("aaaa", "aa") // returns 3
std::int64_t how_many_times(const std::string& str, const std::string& substring) {
    std::int64_t count = 0;
    for (auto pos = str.find(substring); pos != std::string::npos;
         pos = str.find(substring, pos + 1)) {
        ++count;
    }
    return count;
}
