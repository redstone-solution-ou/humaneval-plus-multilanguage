#include <set>
#include <stdexcept>
#include <string>

/// Checks if two words have the same characters, that is, if the set of
/// distinct characters of `s0` equals the set of distinct characters of `s1`.
/// The order and the number of occurrences of the characters do not matter.
///
/// Examples:
///   same_chars("eabcdzzzz", "dddzzzzzzzddeddabc") == true
///   same_chars("abcd", "dddddddabc") == true
///   same_chars("dddddddabc", "abcd") == true
///   same_chars("eabcd", "dddddddabc") == false
///   same_chars("abcd", "dddddddabce") == false
///   same_chars("eabcdzzzz", "dddzzzzzzzddddabc") == false
bool same_chars(const std::string& s0, const std::string& s1) {
    return std::set<char>(s0.begin(), s0.end()) == std::set<char>(s1.begin(), s1.end());
}
