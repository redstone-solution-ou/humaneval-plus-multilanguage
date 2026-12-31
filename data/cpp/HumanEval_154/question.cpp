#include <stdexcept>
#include <string>

/// You are given 2 words. Return true if the second word or any of its
/// rotations is a substring of the first word, and false otherwise.
/// The empty string is a substring of every word.
///
/// Examples:
///   cycpattern_check("abcd", "abd")      => false
///   cycpattern_check("hello", "ell")     => true
///   cycpattern_check("whassup", "psus")  => false
///   cycpattern_check("abab", "baa")      => true
///   cycpattern_check("efef", "eeff")     => false
///   cycpattern_check("himenss", "simen") => true
bool cycpattern_check(const std::string& a, const std::string& b) {
    throw std::logic_error("not implemented");
}
