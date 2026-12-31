#include <algorithm>
#include <stdexcept>
#include <string>

/// Returns an ordered version of the string `s`.
///
/// In the ordered version, every word (words are separated by the space
/// character ' ') is replaced by a new word in which all the characters are
/// arranged in ascending order of their ASCII value.
///
/// Note: the order of the words and the blank spaces of the sentence must be
/// kept.
///
/// Examples:
///   anti_shuffle("Hi") returns "Hi"
///   anti_shuffle("hello") returns "ehllo"
///   anti_shuffle("Hello World!!!") returns "Hello !!!Wdlor"
std::string anti_shuffle(const std::string& s) {
    std::string result = s;
    auto word_begin = result.begin();
    while (true) {
        auto word_end = std::find(word_begin, result.end(), ' ');
        std::sort(word_begin, word_end, [](char a, char b) {
            return static_cast<unsigned char>(a) < static_cast<unsigned char>(b);
        });
        if (word_end == result.end()) {
            break;
        }
        word_begin = word_end + 1;
    }
    return result;
}
