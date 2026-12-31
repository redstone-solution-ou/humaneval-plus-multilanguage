#include <optional>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns the MD5 hash of the bytes of `text`, as a string of 32 lowercase
/// hexadecimal digits.
/// If `text` is empty, returns `std::nullopt`.
///
/// Example:
///   string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
std::optional<std::string> string_to_md5(std::string_view text) {
    throw std::logic_error("not implemented");
}
