#include <optional>
#include <stdexcept>
#include <string>

/// Given a string `text`, return its MD5 hash as a string of 32 lowercase
/// hexadecimal digits. The hash is computed over the bytes of `text`.
/// If `text` is an empty string, return `std::nullopt`.
///
/// Example:
///   string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
std::optional<std::string> string_to_md5(const std::string& text) {
    throw std::logic_error("not implemented");
}
