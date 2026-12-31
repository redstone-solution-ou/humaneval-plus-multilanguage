#include <cstddef>
#include <sstream>
#include <stdexcept>
#include <string>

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
/// The sentence contains words separated by a space. The result contains the
/// selected words, separated by a single space, in the same order as in the
/// original sentence. If no word has a prime length, the result is empty.
///
/// Example 1:
///     words_in_sentence("This is a test") returns "is"
///
/// Example 2:
///     words_in_sentence("lets go for swimming") returns "go for"
///
/// Constraints:
///     * 1 <= sentence.size() <= 100
///     * sentence contains only letters and the spaces between the words
std::string words_in_sentence(const std::string& sentence) {
    std::istringstream input(sentence);
    std::string word;
    std::string result;
    while (input >> word) {
        if (is_prime_length(word.size())) {
            if (!result.empty()) {
                result += ' ';
            }
            result += word;
        }
    }
    return result;
}
