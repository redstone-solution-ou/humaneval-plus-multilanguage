#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>
#include <variant>
#include <vector>

namespace {

// Splits the text on runs of the separator characters, without empty words.
std::vector<std::string> split_on_any(std::string_view text, std::string_view separators) {
    std::vector<std::string> words;
    std::size_t begin = text.find_first_not_of(separators);
    while (begin != std::string_view::npos) {
        const std::size_t end = std::min(text.find_first_of(separators, begin), text.size());
        words.emplace_back(text.substr(begin, end - begin));
        begin = text.find_first_not_of(separators, end);
    }
    return words;
}

}  // namespace

/// Given a string of words, returns the list of the words split on whitespace.
/// If the text contains no space character ' ', splits on commas ',' instead.
/// If it contains no comma either, returns the number of lower-case letters
/// (a-z) with an odd order in the alphabet, where 'a' has order 0, 'b' has
/// order 1, ... and 'z' has order 25.
///
/// Notes:
/// - Only the character ' ' selects the split on whitespace. A text that has
///   other whitespace (such as '\t' or '\n') but no ' ' goes on to the comma rule.
/// - In both splits, any run of separators counts as one separator, and the
///   list never contains empty words. When splitting on commas, any other
///   whitespace in the text also separates words.
///
/// The result holds a std::vector<std::string> when the text is split, and a
/// std::int64_t when the letters are counted.
///
/// Examples:
///   split_words("Hello world!")  // std::vector<std::string>{"Hello", "world!"}
///   split_words("Hello,world!")  // std::vector<std::string>{"Hello", "world!"}
///   split_words("abcdef")        // std::int64_t{3}
std::variant<std::vector<std::string>, std::int64_t> split_words(const std::string& txt) {
    if (txt.contains(' ')) {
        return split_on_any(txt, " \t\n\r\f\v");
    }
    if (txt.contains(',')) {
        return split_on_any(txt, ", \t\n\r\f\v");
    }
    return static_cast<std::int64_t>(std::ranges::count_if(txt, [](char ch) {
        return ch >= 'a' && ch <= 'z' && (ch - 'a') % 2 == 1;
    }));
}
