#include <stdexcept>
#include <string>
#include <string_view>

namespace {

constexpr char swap_case(char ch) {
    if (ch >= 'a' && ch <= 'z') {
        return static_cast<char>(ch - 'a' + 'A');
    }
    if (ch >= 'A' && ch <= 'Z') {
        return static_cast<char>(ch - 'A' + 'a');
    }
    return ch;
}

constexpr bool is_vowel(char ch) {
    return std::string_view{"aeiouAEIOU"}.contains(ch);
}

}  // namespace

/// Encodes a message: swaps the case of all letters, then replaces every
/// vowel in the message with the letter that appears 2 places ahead of that
/// vowel in the English alphabet.
///
/// Assume that the message contains only letters and spaces. Spaces are left
/// unchanged.
///
/// Examples:
///   encode("test") returns "TGST"
///   encode("This is a message") returns "tHKS KS C MGSSCGG"
std::string encode(std::string_view message) {
    std::string result;
    result.reserve(message.size());
    for (char ch : message) {
        const char swapped = swap_case(ch);
        result.push_back(is_vowel(swapped) ? static_cast<char>(swapped + 2) : swapped);
    }
    return result;
}
