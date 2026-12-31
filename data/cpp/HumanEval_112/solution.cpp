#include <algorithm>
#include <cstddef>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

// Splits a UTF-8 string into its code points, each kept as its bytes.
static std::vector<std::string> split_code_points(const std::string& text) {
    std::vector<std::string> result;
    std::size_t i = 0;
    while (i < text.size()) {
        std::size_t j = i + 1;
        while (j < text.size() && (static_cast<unsigned char>(text[j]) & 0xC0) == 0x80) {
            ++j;
        }
        result.push_back(text.substr(i, j - i));
        i = j;
    }
    return result;
}

/// Deletes from `s` every character that is equal to any character in `c`,
/// then checks whether the resulting string is a palindrome.
///
/// A string is called a palindrome if it reads the same backward as forward.
/// Both strings are valid UTF-8, and a character is a Unicode code point
/// (for ASCII text, a single `char`).
///
/// @param s The string to filter.
/// @param c The characters to delete from `s`.
/// @return A pair of the resulting string and `true` if it is a palindrome,
///         `false` otherwise.
///
/// Examples:
///   reverse_delete("abcde", "ae")      returns {"bcd", false}
///   reverse_delete("abcdef", "b")      returns {"acdef", false}
///   reverse_delete("abcdedcba", "ab")  returns {"cdedc", true}
std::pair<std::string, bool> reverse_delete(const std::string& s, const std::string& c) {
    const std::vector<std::string> deleted_list = split_code_points(c);
    const std::set<std::string> deleted(deleted_list.begin(), deleted_list.end());

    std::vector<std::string> kept;
    std::string result;
    for (const std::string& ch : split_code_points(s)) {
        if (!deleted.contains(ch)) {
            kept.push_back(ch);
            result += ch;
        }
    }

    const bool is_palindrome = std::equal(kept.begin(), kept.end(), kept.rbegin());
    return {result, is_palindrome};
}
