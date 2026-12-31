#include <algorithm>
#include <cstddef>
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
    if (b.empty()) {
        return true;
    }
    if (b.size() > a.size()) {
        return false;
    }
    std::string rotation = b;
    for (std::size_t i = 0; i < b.size(); ++i) {
        if (a.find(rotation) != std::string::npos) {
            return true;
        }
        std::rotate(rotation.begin(), rotation.begin() + 1, rotation.end());
    }
    return false;
}
