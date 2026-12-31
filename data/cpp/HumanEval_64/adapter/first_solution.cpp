#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns the number of vowels in `s`, a string representing a word.
///
/// Vowels in this case are 'a', 'e', 'i', 'o', 'u', in lower or upper case.
/// Here, 'y' is also a vowel, but only when it is at the end of the given word.
///
/// Examples:
///   vowels_count("abcde") == 2
///   vowels_count("ACEDY") == 3
std::int64_t vowels_count(const std::string& s) {
    constexpr std::string_view vowels = "aeiouAEIOU";
    std::int64_t count = 0;
    for (char ch : s) {
        if (vowels.find(ch) != std::string_view::npos) {
            ++count;
        }
    }
    if (!s.empty() && (s.back() == 'y' || s.back() == 'Y')) {
        ++count;
    }
    return count;
}
