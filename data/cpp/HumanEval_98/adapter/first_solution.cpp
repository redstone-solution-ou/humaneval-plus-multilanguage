#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

/// Given a string s, returns the number of uppercase vowels
/// ('A', 'E', 'I', 'O', 'U') at even (0-based) indices.
///
/// Examples:
///   count_upper("aBCdEf") returns 1
///   count_upper("abcdefg") returns 0
///   count_upper("dBBE") returns 0
std::int64_t count_upper(const std::string& s) {
    constexpr std::string_view vowels = "AEIOU";
    std::int64_t count = 0;
    for (std::size_t i = 0; i < s.size(); i += 2) {
        if (vowels.find(s[i]) != std::string_view::npos) {
            ++count;
        }
    }
    return count;
}
