#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>

/// You'll be given a string of words, and your task is to count the number
/// of boredoms. A boredom is a sentence that starts with the word "I".
/// Sentences are delimited by '.', '?' or '!'.
///
/// For example:
/// is_bored("Hello world") returns 0
/// is_bored("The sky is blue. The sun is shining. I love this weather") returns 1
std::int64_t is_bored(const std::string& s) {
    const std::string_view text = s;
    std::int64_t count = 0;
    // Skip the whitespace before the first sentence.
    std::size_t pos = text.find_first_not_of(" \t\n\r\f\v");
    while (pos != std::string_view::npos) {
        // pos is the start of a sentence.
        if (text.substr(pos).starts_with("I ")) {
            ++count;
        }
        const std::size_t end = text.find_first_of(".?!", pos);
        if (end == std::string_view::npos) {
            break;
        }
        // Skip the delimiter and the whitespace that follows it.
        pos = text.find_first_not_of(" \t\n\r\f\v", end + 1);
    }
    return count;
}
