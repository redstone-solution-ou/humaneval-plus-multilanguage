#include <cstddef>
#include <set>
#include <stdexcept>
#include <string>

// Returns the set of distinct UTF-8 encoded characters of the text.
static std::set<std::string> distinct_chars(const std::string& text) {
    std::set<std::string> chars;
    std::size_t i = 0;
    while (i < text.size()) {
        std::size_t end = i + 1;
        // Include the continuation bytes (10xxxxxx) of the character.
        while (end < text.size() &&
               (static_cast<unsigned char>(text[end]) & 0xC0) == 0x80) {
            ++end;
        }
        chars.insert(text.substr(i, end - i));
        i = end;
    }
    return chars;
}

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
    return distinct_chars(s0) == distinct_chars(s1);
}
