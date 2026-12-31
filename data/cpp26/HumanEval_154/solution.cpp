#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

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
    if (b.empty()) {
        return true;
    }
    if (b.size() > a.size()) {
        return false;
    }

    // Every rotation of b is a window of length b.size() in b + b.
    const std::string doubled = b + b;
    const std::string_view windows = doubled;
    for (std::size_t i = 0; i < b.size(); ++i) {
        // Do not start a rotation in the middle of a UTF-8 character.
        if ((static_cast<unsigned char>(b[i]) & 0xC0) == 0x80) {
            continue;
        }
        if (a.contains(windows.substr(i, b.size()))) {
            return true;
        }
    }
    return false;
}
