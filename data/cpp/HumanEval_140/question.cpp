#include <stdexcept>
#include <string>

/// Returns a copy of `text` in which the spaces are replaced as follows:
///   - each run of more than 2 consecutive spaces becomes a single '-';
///   - every other space becomes an underscore '_'.
///
/// `text` is a UTF-8 encoded string, and so is the result. A character is a
/// Unicode code point, not a byte. Only the space character ' ' (U+0020) counts
/// as a space; all the other characters, including non-ASCII ones, are kept
/// unchanged.
///
/// Examples:
///   fix_spaces("Example") == "Example"
///   fix_spaces("Example 1") == "Example_1"
///   fix_spaces(" Example 2") == "_Example_2"
///   fix_spaces(" Example   3") == "_Example-3"
std::string fix_spaces(const std::string& text) {
    throw std::logic_error("not implemented");
}
