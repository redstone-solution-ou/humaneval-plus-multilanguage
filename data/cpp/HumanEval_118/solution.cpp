#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

static bool is_vowel(char c) {
    return std::string_view("aeiouAEIOU").find(c) != std::string_view::npos;
}

/// Finds the vowel closest to the right end of `word` that stands between two
/// consonants (case sensitive).
///
/// Vowels at the beginning and at the end of the word do not count. Returns an
/// empty string if no vowel meets the above condition.
///
/// You may assume that the given string contains English letters only.
///
/// Examples:
///   get_closest_vowel("yogurt") == "u"
///   get_closest_vowel("FULL") == "U"
///   get_closest_vowel("quick") == ""
///   get_closest_vowel("ab") == ""
std::string get_closest_vowel(const std::string& word) {
    if (word.size() < 3) {
        return "";
    }
    for (std::size_t i = word.size() - 2; i > 0; --i) {
        if (is_vowel(word[i]) && !is_vowel(word[i - 1]) && !is_vowel(word[i + 1])) {
            return std::string(1, word[i]);
        }
    }
    return "";
}
