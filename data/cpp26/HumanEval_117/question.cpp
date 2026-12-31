#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

/// Given a string `s` and a natural number `n`, returns all the words of `s`
/// that contain exactly `n` consonants, in the order in which they appear in `s`.
///
/// If the string `s` is empty, the function returns an empty vector.
///
/// Note: you may assume that the input string contains only letters and spaces.
///
/// Examples:
///   select_words("Mary had a little lamb", 4) returns {"little"}
///   select_words("Mary had a little lamb", 3) returns {"Mary", "lamb"}
///   select_words("simple white space", 2) returns {}
///   select_words("Hello world", 4) returns {"world"}
///   select_words("Uncle sam", 3) returns {"Uncle"}
std::vector<std::string> select_words(std::string_view s, std::int64_t n) {
    throw std::logic_error("not implemented");
}
