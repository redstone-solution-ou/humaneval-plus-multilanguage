#include <cstdint>
#include <stdexcept>
#include <string>
#include <variant>
#include <vector>

// Splits txt on runs of the given separator characters, without empty words.
static std::vector<std::string> split_on_any(const std::string& txt, const std::string& separators) {
    std::vector<std::string> words;
    std::size_t start = txt.find_first_not_of(separators);
    while (start != std::string::npos) {
        const std::size_t end = txt.find_first_of(separators, start);
        if (end == std::string::npos) {
            words.push_back(txt.substr(start));
            break;
        }
        words.push_back(txt.substr(start, end - start));
        start = txt.find_first_not_of(separators, end);
    }
    return words;
}

/// Splits a string of words, or counts some of its letters.
///
/// - If `txt` contains a space (' '), returns the list of words of `txt`, split
///   on whitespace.
/// - Otherwise, if `txt` contains a comma, returns the list of words of `txt`,
///   split on commas (and on any other whitespace that is present).
/// - Otherwise, returns the number of lower-case letters of `txt` with an odd
///   order in the alphabet, where 'a' has order 0, 'b' has order 1, ...,
///   'z' has order 25.
///
/// Consecutive separators count as one, and leading and trailing separators are
/// ignored, so the list never contains empty words (and it can be empty).
///
/// Examples:
///   split_words("Hello world!")  // {"Hello", "world!"}
///   split_words("Hello,world!")  // {"Hello", "world!"}
///   split_words("abcdef")        // 3
std::variant<std::vector<std::string>, std::int64_t> split_words(const std::string& txt) {
    const std::string whitespace = " \t\n\r\f\v";
    if (txt.find(' ') != std::string::npos) {
        return split_on_any(txt, whitespace);
    }
    if (txt.find(',') != std::string::npos) {
        return split_on_any(txt, whitespace + ",");
    }
    std::int64_t count = 0;
    for (const char ch : txt) {
        if (ch >= 'a' && ch <= 'z' && (ch - 'a') % 2 == 1) {
            ++count;
        }
    }
    return count;
}
