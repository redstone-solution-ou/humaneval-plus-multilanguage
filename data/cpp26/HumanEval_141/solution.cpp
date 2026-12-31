#include <algorithm>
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
    // Bytes of multi-byte UTF-8 sequences are never ASCII, so a scan of the
    // bytes finds exactly the ASCII digits and dots.
    const auto is_digit = [](char ch) { return ch >= '0' && ch <= '9'; };
    // Only the letters 'a'-'z' and 'A'-'Z' are letters of the Latin alphabet
    // here: an accented letter such as U+00E9 is not one of them.
    const auto starts_with_latin_letter = [](std::string_view text) {
        if (text.empty()) {
            return false;
        }
        const char first = text.front();
        return (first >= 'a' && first <= 'z') || (first >= 'A' && first <= 'Z');
    };

    if (std::ranges::count_if(file_name, is_digit) > 3) {
        return "No";
    }
    if (std::ranges::count(file_name, '.') != 1) {
        return "No";
    }

    const auto dot = file_name.find('.');
    const std::string_view stem = file_name.substr(0, dot);
    const std::string_view extension = file_name.substr(dot + 1);

    if (!starts_with_latin_letter(stem)) {
        return "No";
    }
    if (extension != "txt" && extension != "exe" && extension != "dll") {
        return "No";
    }
    return "Yes";
}
