#include <array>
#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

// Returns the length in bytes of the separator at the start of `text`,
// or 0 if `text` does not start with a separator.
static std::size_t separator_length(std::string_view text) {
    static constexpr std::string_view ascii = ", \t\n\v\f\r\x1C\x1D\x1E\x1F";
    static constexpr auto unicode = std::to_array<std::string_view>({
        "\xC2\x85",      // U+0085
        "\xC2\xA0",      // U+00A0
        "\xE1\x9A\x80",  // U+1680
        "\xE2\x80\xA8",  // U+2028
        "\xE2\x80\xA9",  // U+2029
        "\xE2\x80\xAF",  // U+202F
        "\xE2\x81\x9F",  // U+205F
        "\xE3\x80\x80",  // U+3000
    });

    if (text.empty()) {
        return 0;
    }
    if (ascii.contains(text.front())) {
        return 1;
    }
    for (std::string_view space : unicode) {
        if (text.starts_with(space)) {
            return space.size();
        }
    }
    // U+2000 to U+200A
    if (text.size() >= 3 && text.starts_with("\xE2\x80")) {
        const auto last = static_cast<unsigned char>(text[2]);
        if (last >= 0x80 && last <= 0x8A) {
            return 3;
        }
    }
    return 0;
}

/// Splits a string of words separated by commas or spaces into its words.
///
/// Returns the words in the order in which they appear in `s`. A run of
/// several separators counts as one, so the result never contains an empty
/// word; it is empty if `s` has no words. Every whitespace character (tabs,
/// newlines and Unicode whitespace included) counts as a space. `s` is UTF-8.
///
/// Examples:
///   words_string("Hi, my name is John")
///     // returns {"Hi", "my", "name", "is", "John"}
///   words_string("One, two, three, four, five, six")
///     // returns {"One", "two", "three", "four", "five", "six"}
std::vector<std::string> words_string(const std::string& s) {
    std::vector<std::string> words;
    std::string word;
    const std::string_view text = s;

    for (std::size_t i = 0; i < text.size();) {
        if (const std::size_t length = separator_length(text.substr(i)); length > 0) {
            if (!word.empty()) {
                words.push_back(std::exchange(word, {}));
            }
            i += length;
        } else {
            word += text[i];
            ++i;
        }
    }
    if (!word.empty()) {
        words.push_back(std::move(word));
    }
    return words;
}
