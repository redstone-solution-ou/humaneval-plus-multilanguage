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
    if (txt.find_first_of(" \n\r\t") != std::string::npos) {
        // Split on runs of whitespace, without empty words.
        const std::string whitespace = " \t\n\r\f\v\x1c\x1d\x1e\x1f";
        std::vector<std::string> words;
        std::size_t start = txt.find_first_not_of(whitespace);
        while (start != std::string::npos) {
            const std::size_t end = txt.find_first_of(whitespace, start);
            if (end == std::string::npos) {
                words.push_back(txt.substr(start));
                break;
            }
            words.push_back(txt.substr(start, end - start));
            start = txt.find_first_not_of(whitespace, end);
        }
        return words;
    }
    if (txt.find(',') != std::string::npos) {
        // Split on runs of commas, without empty words.
        std::vector<std::string> words;
        std::size_t start = txt.find_first_not_of(',');
        while (start != std::string::npos) {
            const std::size_t end = txt.find(',', start);
            if (end == std::string::npos) {
                words.push_back(txt.substr(start));
                break;
            }
            words.push_back(txt.substr(start, end - start));
            start = txt.find_first_not_of(',', end);
        }
        return words;
    }
    std::int64_t count = 0;
    for (const char ch : txt) {
        if (ch >= 'a' && ch <= 'z' && (ch - 'a') % 2 == 1) {
            ++count;
        }
    }
    return count;
}
