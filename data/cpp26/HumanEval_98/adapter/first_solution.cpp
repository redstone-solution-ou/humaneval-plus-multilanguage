#include <cstdint>
#include <stdexcept>
#include <string_view>

/// Given a string `s`, counts the uppercase vowels ('A', 'E', 'I', 'O', 'U')
/// at even (0-based) indices.
///
/// Indices count characters (Unicode code points). `s` is valid UTF-8, so a
/// non-ASCII character takes several bytes but only one index.
///
/// Examples:
///   count_upper("aBCdEf") returns 1
///   count_upper("abcdefg") returns 0
///   count_upper("dBBE") returns 0
std::int64_t count_upper(std::string_view s) {
    constexpr std::string_view vowels = "AEIOU";
    std::int64_t count = 0;
    bool even = true;
    for (const char ch : s) {
        // Skip UTF-8 continuation bytes: they do not start a character.
        if ((static_cast<unsigned char>(ch) & 0xC0) == 0x80) {
            continue;
        }
        if (even && vowels.contains(ch)) {
            ++count;
        }
        even = !even;
    }
    return count;
}
