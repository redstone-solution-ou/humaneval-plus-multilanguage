#include <stdexcept>
#include <string>
#include <vector>

/// Splits a string of words separated by commas or whitespace into its words.
///
/// Any run of commas and ASCII whitespace characters (space, '\t', '\n', '\v',
/// '\f', '\r') acts as a single separator, so the result never contains empty
/// words. If the string contains no words, the result is empty.
///
/// @param s The string of words to split.
/// @return The words, in the order in which they appear in s.
///
/// Examples:
///   words_string("Hi, my name is John")
///       returns {"Hi", "my", "name", "is", "John"}
///   words_string("One, two, three, four, five, six")
///       returns {"One", "two", "three", "four", "five", "six"}
std::vector<std::string> words_string(const std::string& s) {
    throw std::logic_error("not implemented");
}
