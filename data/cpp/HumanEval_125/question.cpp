#include <cstdint>
#include <stdexcept>
#include <string>
#include <variant>
#include <vector>

/// Splits a string of words, or counts some of its letters.
///
/// - If `txt` contains whitespace, returns the list of words of `txt`, split
///   on whitespace.
/// - Otherwise, if `txt` contains a comma ',', returns the list of words of
///   `txt`, split on commas.
/// - Otherwise, returns the number of lower-case letters of `txt` with an odd
///   order in the alphabet, where 'a' has order 0, 'b' has order 1, ...,
///   'z' has order 25.
///
/// Examples:
///   split_words("Hello world!")  // {"Hello", "world!"}
///   split_words("Hello,world!")  // {"Hello", "world!"}
///   split_words("abcdef")        // 3
std::variant<std::vector<std::string>, std::int64_t> split_words(const std::string& txt) {
    throw std::logic_error("not implemented");
}
