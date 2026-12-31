#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns the given UTF-8 string with its characters (code points) in reverse order.
std::string reversed(std::string_view string) {
    std::string result;
    result.reserve(string.size());
    std::size_t end = string.size();
    for (std::size_t i = string.size(); i-- > 0;) {
        // Bytes of the form 10xxxxxx continue a character, all others start one.
        if ((string[i] & 0xC0) != 0x80) {
            result.append(string.substr(i, end - i));
            end = i;
        }
    }
    result.append(string.substr(0, end));
    return result;
}

/// Tests if the given string is a palindrome.
bool is_palindrome(std::string_view string) {
    return string == reversed(string);
}

/// Finds the shortest palindrome that begins with the supplied string.
///
/// The string is UTF-8, and a palindrome is defined on its characters
/// (code points), not on its bytes.
///
/// The idea of the algorithm is simple:
/// - Find the longest suffix of the supplied string that is a palindrome.
/// - Append to the end of the string the reverse of the prefix that comes
///   before the palindromic suffix.
///
/// Examples:
///   make_palindrome("")      // returns ""
///   make_palindrome("cat")   // returns "catac"
///   make_palindrome("cata")  // returns "catac"
std::string make_palindrome(std::string_view string) {
    std::string result(string);
    for (std::size_t i = 0; i < string.size(); ++i) {
        if ((string[i] & 0xC0) == 0x80) {
            continue;  // not the start of a character
        }
        if (is_palindrome(string.substr(i))) {
            result += reversed(string.substr(0, i));
            break;
        }
    }
    return result;
}
