#include <stdexcept>
#include <string_view>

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
    throw std::logic_error("not implemented");
}
