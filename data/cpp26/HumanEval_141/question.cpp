#include <stdexcept>
#include <string>
#include <string_view>

/// Checks whether a string is a valid file name.
///
/// Returns "Yes" if the file's name is valid, and "No" otherwise.
///
/// A file's name is valid if and only if all the following conditions are met:
/// - There are no more than three digits ('0'-'9') in the file's name.
/// - The file's name contains exactly one dot '.'.
/// - The substring before the dot is not empty, and it starts with a letter
///   from the Latin alphabet ('a'-'z' and 'A'-'Z').
/// - The substring after the dot is one of these: "txt", "exe", "dll".
///
/// The file name is UTF-8 text and may contain non-ASCII characters. A
/// character is a Unicode code point, not a byte. Only the ASCII characters
/// '0'-'9' count as digits.
///
/// Examples:
///   file_name_check("example.txt")   // => "Yes"
///   file_name_check("1example.dll")  // => "No" (the name should start with a
///                                    //    letter from the Latin alphabet)
std::string file_name_check(std::string_view file_name) {
    throw std::logic_error("not implemented");
}
