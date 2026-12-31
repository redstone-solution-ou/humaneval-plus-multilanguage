#include <array>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <stdexcept>
#include <string>

namespace {

// The MD5 constants: floor(2^32 * |sin(i + 1)|).
std::array<std::uint32_t, 64> make_md5_table() {
    std::array<std::uint32_t, 64> table{};
    for (int i = 0; i < 64; ++i) {
        table[i] = static_cast<std::uint32_t>(
            std::floor(4294967296.0 * std::fabs(std::sin(static_cast<double>(i + 1)))));
    }
    return table;
}

std::string md5_hex(const std::string& text) {
    static const std::array<std::uint32_t, 64> table = make_md5_table();
    static constexpr int shifts[4][4] = {
        {7, 12, 17, 22}, {5, 9, 14, 20}, {4, 11, 16, 23}, {6, 10, 15, 21}};

    // Padding: 0x80, zeros, then the length in bits (64-bit little-endian).
    std::string message = text;
    const std::uint64_t bit_length = static_cast<std::uint64_t>(text.size()) * 8;
    message.push_back(static_cast<char>(0x80));
    while (message.size() % 64 != 56) {
        message.push_back('\0');
    }
    for (int i = 0; i < 8; ++i) {
        message.push_back(static_cast<char>((bit_length >> (8 * i)) & 0xff));
    }

    std::array<std::uint32_t, 4> state = {0x67452301u, 0xefcdab89u, 0x98badcfeu, 0x10325476u};

    for (std::size_t offset = 0; offset < message.size(); offset += 64) {
        std::array<std::uint32_t, 16> words{};
        for (std::size_t i = 0; i < 64; ++i) {
            words[i / 4] |= static_cast<std::uint32_t>(
                                static_cast<unsigned char>(message[offset + i]))
                            << (8 * (i % 4));
        }

        std::uint32_t a = state[0], b = state[1], c = state[2], d = state[3];
        for (int i = 0; i < 64; ++i) {
            std::uint32_t f = 0;
            int g = 0;
            switch (i / 16) {
                case 0:
                    f = (b & c) | (~b & d);
                    g = i;
                    break;
                case 1:
                    f = (d & b) | (~d & c);
                    g = (5 * i + 1) % 16;
                    break;
                case 2:
                    f = b ^ c ^ d;
                    g = (3 * i + 5) % 16;
                    break;
                default:
                    f = c ^ (b | ~d);
                    g = (7 * i) % 16;
                    break;
            }
            const std::uint32_t sum = a + f + table[i] + words[g];
            a = d;
            d = c;
            c = b;
            b += std::rotl(sum, shifts[i / 16][i % 4]);
        }
        state[0] += a;
        state[1] += b;
        state[2] += c;
        state[3] += d;
    }

    static constexpr char digits[] = "0123456789abcdef";
    std::string hex;
    hex.reserve(32);
    for (std::uint32_t word : state) {
        for (int i = 0; i < 4; ++i) {
            const std::uint32_t byte = (word >> (8 * i)) & 0xff;
            hex.push_back(digits[byte >> 4]);
            hex.push_back(digits[byte & 0x0f]);
        }
    }
    return hex;
}

}  // namespace

/// Given a string `text`, return its MD5 hash as a string of 32 lowercase
/// hexadecimal digits. The hash is computed over the bytes of `text`.
/// If `text` is an empty string, return `std::nullopt`.
///
/// Example:
///   string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
std::optional<std::string> string_to_md5(const std::string& text) {
    if (text.empty()) {
        return std::nullopt;
    }
    return md5_hex(text);
}
