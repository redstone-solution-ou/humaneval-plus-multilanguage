#include <array>
#include <bit>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <format>
#include <iterator>
#include <optional>
#include <stdexcept>
#include <string>
#include <string_view>

namespace {

// The MD5 constants: floor(2^32 * |sin(i + 1)|).
std::array<std::uint32_t, 64> make_md5_table() {
    std::array<std::uint32_t, 64> table{};
    for (std::size_t i = 0; i < table.size(); ++i) {
        const double s = std::abs(std::sin(static_cast<double>(i + 1)));
        table[i] = static_cast<std::uint32_t>(std::floor(s * 4294967296.0));
    }
    return table;
}

std::array<std::uint32_t, 4> md5_words(std::string_view text) {
    static const std::array<std::uint32_t, 64> table = make_md5_table();
    static constexpr int shifts[4][4] = {
        {7, 12, 17, 22}, {5, 9, 14, 20}, {4, 11, 16, 23}, {6, 10, 15, 21}};

    // Padding: a 1 bit, zeros, then the length in bits (64-bit little endian).
    std::string data(text);
    const std::uint64_t bit_length = static_cast<std::uint64_t>(text.size()) * 8;
    data.push_back(static_cast<char>(0x80));
    while (data.size() % 64 != 56) {
        data.push_back('\0');
    }
    for (int i = 0; i < 8; ++i) {
        data.push_back(static_cast<char>((bit_length >> (8 * i)) & 0xff));
    }

    std::array<std::uint32_t, 4> state{0x67452301u, 0xefcdab89u, 0x98badcfeu, 0x10325476u};
    for (std::size_t offset = 0; offset < data.size(); offset += 64) {
        std::array<std::uint32_t, 16> block{};
        for (std::size_t i = 0; i < 64; ++i) {
            const std::uint32_t byte = static_cast<unsigned char>(data[offset + i]);
            block[i / 4] |= byte << (8 * (i % 4));
        }

        auto [a, b, c, d] = state;
        for (std::size_t i = 0; i < 64; ++i) {
            std::uint32_t f = 0;
            std::size_t g = 0;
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
            const std::uint32_t sum = a + f + table[i] + block[g];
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
    return state;
}

}  // namespace

/// Returns the MD5 hash of the bytes of `text`, as a string of 32 lowercase
/// hexadecimal digits.
/// If `text` is empty, returns `std::nullopt`.
///
/// Example:
///   string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
std::optional<std::string> string_to_md5(std::string_view text) {
    if (text.empty()) {
        return std::nullopt;
    }
    std::string digest;
    digest.reserve(32);
    for (const std::uint32_t word : md5_words(text)) {
        for (int i = 0; i < 4; ++i) {
            const std::uint32_t byte = (word >> (8 * i)) & 0xffu;
            std::format_to(std::back_inserter(digest), "{:02x}", byte);
        }
    }
    return digest;
}
