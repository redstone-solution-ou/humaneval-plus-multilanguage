#include <cstdint>
#include <stdexcept>
#include <string_view>

/// Given a string, find out how many distinct characters (regardless of case)
/// it consists of.
///
/// The string is valid UTF-8. A character is a Unicode code point, not a byte
/// or a UTF-16 unit. Case is ignored for non-ASCII letters too: the result is
/// the number of distinct code points in the string after the full Unicode
/// lowercase mapping. In that mapping, U+0130 becomes the two code points
/// 'i' and U+0307, and a capital sigma at the end of a word becomes the final
/// sigma U+03C2 (elsewhere it becomes U+03C3). There is no other case folding:
/// for example, U+00DF (sharp s) stays as it is.
///
/// Examples:
///   count_distinct_characters("xyzXYZ") == 3
///   count_distinct_characters("Jerry") == 4
///   count_distinct_characters("Éé") == 1
std::int64_t count_distinct_characters(std::string_view string) {
    throw std::logic_error("not implemented");
}
