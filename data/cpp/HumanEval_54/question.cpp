#include <stdexcept>
#include <string>

/// Check if two words have the same characters, that is, if the set of
/// distinct characters of `s0` equals the set of distinct characters of `s1`.
/// The number of occurrences and the order of the characters do not matter.
///
/// Examples:
///   same_chars("eabcdzzzz", "dddzzzzzzzddeddabc")  // returns true
///   same_chars("abcd", "dddddddabc")               // returns true
///   same_chars("dddddddabc", "abcd")               // returns true
///   same_chars("eabcd", "dddddddabc")              // returns false
///   same_chars("abcd", "dddddddabce")              // returns false
///   same_chars("eabcdzzzz", "dddzzzzzzzddddabc")   // returns false
bool same_chars(const std::string& s0, const std::string& s1) {
    throw std::logic_error("not implemented");
}
