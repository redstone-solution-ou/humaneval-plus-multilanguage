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
    throw std::logic_error("not implemented");
}
