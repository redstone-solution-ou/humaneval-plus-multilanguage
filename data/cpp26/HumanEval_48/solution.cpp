#include <algorithm>
#include <cstddef>
#include <ranges>
#include <stdexcept>
#include <string_view>
#include <vector>

// Splits valid UTF-8 text into one view per code point.
static std::vector<std::string_view> split_code_points(std::string_view text) {
    std::vector<std::string_view> result;
    std::size_t start = 0;
    while (start < text.size()) {
        std::size_t end = start + 1;
        // Continuation bytes have the form 10xxxxxx.
        while (end < text.size() &&
               (static_cast<unsigned char>(text[end]) & 0xC0) == 0x80) {
            ++end;
        }
        result.push_back(text.substr(start, end - start));
        start = end;
    }
    return result;
}

/// Checks whether the given string is a palindrome, that is, whether it reads
/// the same forwards and backwards.
///
/// `text` is valid UTF-8, and it is compared by Unicode code points, not by
/// bytes. The empty string is a palindrome.
///
/// Examples:
///   is_palindrome("")      // returns true
///   is_palindrome("aba")   // returns true
///   is_palindrome("aaaaa") // returns true
///   is_palindrome("zbcd")  // returns false
bool is_palindrome(std::string_view text) {
    const auto code_points = split_code_points(text);
    return std::ranges::equal(code_points, code_points | std::views::reverse);
}
