#include <cstddef>
#include <stdexcept>
#include <string>
#include <vector>

// Splits a UTF-8 string into its code points, each kept as its bytes.
static std::vector<std::string> split_code_points(const std::string& str) {
    std::vector<std::string> chars;
    for (char ch : str) {
        const bool continuation = (static_cast<unsigned char>(ch) & 0xC0) == 0x80;
        if (continuation && !chars.empty()) {
            chars.back() += ch;
        } else {
            chars.emplace_back(1, ch);
        }
    }
    return chars;
}

// Tests if the characters from index start to the end form a palindrome.
static bool is_palindrome_from(const std::vector<std::string>& chars, std::size_t start) {
    std::size_t left = start;
    std::size_t right = chars.size();
    while (left < right) {
        --right;
        if (chars[left] != chars[right]) {
            return false;
        }
        ++left;
    }
    return true;
}

/// Finds the shortest palindrome that begins with the supplied string.
///
/// The algorithm idea is simple:
/// - Find the longest suffix of the supplied string that is a palindrome.
/// - Append to the end of the string the reverse of the prefix that comes
///   before the palindromic suffix.
///
/// The string is valid UTF-8. A character is a Unicode code point, so a
/// multi-byte character is kept whole when the prefix is reversed.
///
/// Examples:
///   make_palindrome("")     returns ""
///   make_palindrome("cat")  returns "catac"
///   make_palindrome("cata") returns "catac"
std::string make_palindrome(const std::string& str) {
    const std::vector<std::string> chars = split_code_points(str);
    std::size_t start = 0;
    while (!is_palindrome_from(chars, start)) {
        ++start;
    }
    std::string result = str;
    while (start > 0) {
        --start;
        result += chars[start];
    }
    return result;
}
