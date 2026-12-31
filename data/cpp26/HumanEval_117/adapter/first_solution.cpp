#include <algorithm>
#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

namespace {

bool is_vowel(char ch) {
    return std::string_view{"aeiouAEIOU"}.contains(ch);
}

}  // namespace

/// Given a string `s` and a natural number `n`, returns all the words of `s`
/// that contain exactly `n` consonants, in the order in which they appear in `s`.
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
std::vector<std::string> select_words(std::string_view s, std::int64_t n) {
    constexpr std::string_view whitespace = " \t\n\r\f\v";
    std::vector<std::string> result;
    auto start = s.find_first_not_of(whitespace);
    while (start != std::string_view::npos) {
        const auto end = std::min(s.find_first_of(whitespace, start), s.size());
        const std::string_view word = s.substr(start, end - start);
        const std::int64_t consonants =
            std::ranges::count_if(word, [](char ch) { return !is_vowel(ch); });
        if (consonants == n) {
            result.emplace_back(word);
        }
        start = s.find_first_not_of(whitespace, end);
    }
    return result;
}
