#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

static bool is_prime_length(std::size_t n) {
    if (n < 2) {
        return false;
    }
    for (std::size_t d = 2; d * d <= n; ++d) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/// Returns the words of a sentence whose lengths are prime numbers.
///
/// You are given a string representing a sentence. The sentence contains some
/// words separated by a space. Return a string that contains the words from the
/// original sentence whose lengths are prime numbers, separated by a space. The
/// order of the words in the new string is the same as in the original one.
///
/// Example 1:
///     words_in_sentence("This is a test") == "is"
///
/// Example 2:
///     words_in_sentence("lets go for swimming") == "go for"
///
/// Constraints:
///     * 1 <= sentence.size() <= 100
///     * sentence contains only letters and the spaces between the words
std::string words_in_sentence(std::string_view sentence) {
    constexpr std::string_view whitespace = " \t\n\r\f\v";
    std::string result;
    std::size_t start = sentence.find_first_not_of(whitespace);
    while (start != std::string_view::npos) {
        std::size_t end = sentence.find_first_of(whitespace, start);
        if (end == std::string_view::npos) {
            end = sentence.size();
        }
        const std::string_view word = sentence.substr(start, end - start);
        if (is_prime_length(word.size())) {
            if (!result.empty()) {
                result += ' ';
            }
            result += word;
        }
        start = sentence.find_first_not_of(whitespace, end);
    }
    return result;
}
