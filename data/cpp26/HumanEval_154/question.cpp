#include <stdexcept>
#include <string>

/// Returns true if the word `b`, or any of its rotations, is a substring of
/// the word `a`, and false otherwise.
///
/// The words are UTF-8 strings, and a rotation moves whole characters.
/// An empty `b` is a substring of every word.
///
/// Examples:
///   cycpattern_check("abcd", "abd")      // false
///   cycpattern_check("hello", "ell")     // true
///   cycpattern_check("whassup", "psus")  // false
///   cycpattern_check("abab", "baa")      // true
///   cycpattern_check("efef", "eeff")     // false
///   cycpattern_check("himenss", "simen") // true
bool cycpattern_check(const std::string& a, const std::string& b) {
    throw std::logic_error("not implemented");
}
