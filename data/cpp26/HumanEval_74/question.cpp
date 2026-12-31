#include <stdexcept>
#include <string>
#include <vector>

/// Accepts two lists of strings and returns the list whose strings have the
/// smaller total number of characters.
///
/// If the two lists have the same number of characters, returns the first list.
///
/// The strings are encoded in UTF-8 and can hold non-ASCII text. A character is
/// a Unicode code point, not a byte: "é" counts as one character, although it
/// takes two bytes.
///
/// Examples:
///   total_match({}, {}) => {}
///   total_match({"hi", "admin"}, {"hI", "Hi"}) => {"hI", "Hi"}
///   total_match({"hi", "admin"}, {"hi", "hi", "admin", "project"}) => {"hi", "admin"}
///   total_match({"hi", "admin"}, {"hI", "hi", "hi"}) => {"hI", "hi", "hi"}
///   total_match({"4"}, {"1", "2", "3", "4", "5"}) => {"4"}
std::vector<std::string> total_match(const std::vector<std::string>& lst1,
                                     const std::vector<std::string>& lst2) {
    throw std::logic_error("not implemented");
}
