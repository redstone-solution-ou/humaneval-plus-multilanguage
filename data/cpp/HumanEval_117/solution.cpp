#include <cstdint>
#include <sstream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

static bool is_vowel(char c) {
    return std::string_view("aeiouAEIOU").find(c) != std::string_view::npos;
}

/// Given a string `s` and a natural number `n`, returns all words from `s`
/// that contain exactly `n` consonants, in the order in which these words
/// appear in `s`.
///
/// If the string `s` is empty, the function returns an empty vector.
///
/// Note: you may assume that the input string contains only letters and spaces.
///
/// Examples:
///   select_words("Mary had a little lamb", 4) returns {"little"}
///   select_words("Mary had a little lamb", 3) returns {"Mary", "lamb"}
///   select_words("simple white space", 2) returns {}
///   select_words("Hello world", 4) returns {"world"}
///   select_words("Uncle sam", 3) returns {"Uncle"}
std::vector<std::string> select_words(const std::string& s, std::int64_t n) {
    std::vector<std::string> result;
    std::istringstream words(s);
    std::string word;
    while (words >> word) {
        std::int64_t consonants = 0;
        for (char c : word) {
            if (!is_vowel(c)) {
                ++consonants;
            }
        }
        if (consonants == n) {
            result.push_back(word);
        }
    }
    return result;
}
