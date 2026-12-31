#include <stdexcept>
#include <string>

/// Checks if the given string is a palindrome.
///
/// The text is encoded in UTF-8, and it is compared character by character
/// (by Unicode code point), not byte by byte.
///
/// Examples:
///   is_palindrome("")      // returns true
///   is_palindrome("aba")   // returns true
///   is_palindrome("aaaaa") // returns true
///   is_palindrome("zbcd")  // returns false
bool is_palindrome(const std::string& text) {
    std::string reversed;
    reversed.reserve(text.size());
    std::size_t end = text.size();
    while (end > 0) {
        // Move back to the first byte of the last remaining character.
        std::size_t start = end - 1;
        while (start > 0 && (static_cast<unsigned char>(text[start]) & 0xC0) == 0x80) {
            --start;
        }
        reversed.append(text, start, end - start);
        end = start;
    }
    return reversed == text;
}
