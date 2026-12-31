#include <algorithm>
#include <ranges>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns an ordered version of the string `s`.
///
/// In the ordered version, every word (words are separated by the space
/// character ' ') is replaced by a new word in which all the characters are
/// arranged in ascending order of their ASCII values.
///
/// Note: the order of the words and the blank spaces of the sentence must be
/// kept.
///
/// Examples:
///   anti_shuffle("Hi")             returns "Hi"
///   anti_shuffle("hello")          returns "ehllo"
///   anti_shuffle("Hello World!!!") returns "Hello !!!Wdlor"
std::string anti_shuffle(std::string_view s) {
    std::string result(s);
    for (auto word : result | std::views::split(' ')) {
        std::ranges::sort(word);
    }
    return result;
}
