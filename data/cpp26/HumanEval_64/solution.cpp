#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string_view>

/// Returns the number of vowels in the word `s`.
///
/// Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower case or in
/// upper case. Here, 'y' (or 'Y') is also a vowel, but only when it is at the
/// end of the given word.
///
/// Examples:
///   vowels_count("abcde") == 2
///   vowels_count("ACEDY") == 3
std::int64_t vowels_count(std::string_view s) {
    constexpr std::string_view vowels = "aeiouAEIOU";
    std::int64_t count = std::ranges::count_if(
        s, [&](char c) { return vowels.contains(c); });
    if (s.ends_with('y') || s.ends_with('Y')) {
        ++count;
    }
    return count;
}
