#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

/// You'll be given a string of words, and your task is to count the number
/// of boredoms. A boredom is a sentence that starts with the word "I".
/// Sentences are delimited by '.', '?' or '!'.
///
/// For example:
///     is_bored("Hello world") == 0
///     is_bored("The sky is blue. The sun is shining. I love this weather") == 1
std::int64_t is_bored(const std::string& s) {
    constexpr std::string_view delimiters = ".?!";
    constexpr std::string_view whitespace = " \t\n\r\f\v";

    // Each sentence is taken without the whitespace around it, the first one too.
    std::string_view rest = s;
    const auto first = rest.find_first_not_of(whitespace);
    if (first == std::string_view::npos) {
        return 0;
    }
    rest.remove_prefix(first);
    std::int64_t count = 0;
    while (true) {
        if (rest.starts_with("I ")) {
            ++count;
        }
        const auto end = rest.find_first_of(delimiters);
        if (end == std::string_view::npos) {
            break;
        }
        const auto next = rest.find_first_not_of(whitespace, end + 1);
        if (next == std::string_view::npos) {
            break;
        }
        rest.remove_prefix(next);
    }
    return count;
}
