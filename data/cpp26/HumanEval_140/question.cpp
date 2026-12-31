#include <stdexcept>
#include <string>
#include <string_view>

/// Given a string `text`, replace all spaces in it with underscores, and if the
/// string has more than 2 consecutive spaces, replace that whole run of
/// consecutive spaces with a single '-'.
///
/// `text` is UTF-8 encoded, and so is the result. A character is a Unicode code
/// point, not a byte. A space is the character U+0020; all other characters,
/// including non-ASCII ones, are kept unchanged.
///
/// Examples:
///   fix_spaces("Example") == "Example"
///   fix_spaces("Example 1") == "Example_1"
///   fix_spaces(" Example 2") == "_Example_2"
///   fix_spaces(" Example   3") == "_Example-3"
std::string fix_spaces(std::string_view text) {
    throw std::logic_error("not implemented");
}
