#include <stdexcept>
#include <string>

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
    throw std::logic_error("not implemented");
}
