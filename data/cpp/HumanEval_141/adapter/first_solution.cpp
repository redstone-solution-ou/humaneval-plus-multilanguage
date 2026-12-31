#include <stdexcept>
#include <string>

/// Checks whether a string is a valid file name.
///
/// Returns "Yes" if the file's name is valid, and "No" otherwise.
/// A file's name is considered to be valid if and only if all the following
/// conditions are met:
/// - There are no more than three digits ('0'-'9') in the file's name.
/// - The file's name contains exactly one dot '.'.
/// - The substring before the dot is not empty, and it starts with a letter
///   from the Latin alphabet ('a'-'z' and 'A'-'Z').
/// - The substring after the dot is one of these: "txt", "exe", "dll".
///
/// The file name is UTF-8 text and may contain non-ASCII characters. A
/// character is a Unicode code point, not a byte. Only the ASCII digits and
/// the ASCII letters listed above count as digits and Latin letters.
///
/// Examples:
///   file_name_check("example.txt")   // => "Yes"
///   file_name_check("1example.dll")  // => "No" (the name should start with a
///                                    //    letter from the Latin alphabet)
std::string file_name_check(const std::string& file_name) {
    // All the relevant characters are ASCII, and the bytes of a multi-byte
    // UTF-8 sequence are never ASCII, so a scan of the bytes is correct.
    int digits = 0;
    int dots = 0;
    for (char ch : file_name) {
        if (ch >= '0' && ch <= '9') {
            ++digits;
        } else if (ch == '.') {
            ++dots;
        }
    }
    if (digits > 3 || dots != 1) {
        return "No";
    }

    // The name has one dot, so it is not empty. If the part before the dot is
    // empty, the first character is the dot, which is not a letter.
    const char first = file_name.front();
    const bool starts_with_letter =
        (first >= 'a' && first <= 'z') || (first >= 'A' && first <= 'Z');
    if (!starts_with_letter) {
        return "No";
    }

    const std::string extension = file_name.substr(file_name.find('.') + 1);
    if (extension == "txt" || extension == "exe" || extension == "dll") {
        return "Yes";
    }
    return "No";
}
