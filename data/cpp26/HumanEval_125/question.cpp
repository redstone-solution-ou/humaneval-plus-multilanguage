#include <cstdint>
#include <stdexcept>
#include <string>
#include <variant>
#include <vector>

/// Given a string of words, returns the list of the words split on whitespace.
/// If the text contains no whitespace, splits on commas ',' instead.
/// If it contains no comma either, returns the number of lower-case letters
/// (a-z) with an odd order in the alphabet, where 'a' has order 0, 'b' has
/// order 1, ... and 'z' has order 25.
///
/// The result holds a std::vector<std::string> when the text is split, and a
/// std::int64_t when the letters are counted.
///
/// Examples:
///   split_words("Hello world!")  // std::vector<std::string>{"Hello", "world!"}
///   split_words("Hello,world!")  // std::vector<std::string>{"Hello", "world!"}
///   split_words("abcdef")        // std::int64_t{3}
std::variant<std::vector<std::string>, std::int64_t> split_words(const std::string& txt) {
    throw std::logic_error("not implemented");
}
