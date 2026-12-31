#include <algorithm>
#include <cstddef>
#include <iterator>
#include <locale>
#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>

namespace {

std::u32string decode_utf8(std::string_view s) {
    std::u32string out;
    for (std::size_t i = 0; i < s.size();) {
        const auto lead = static_cast<unsigned char>(s[i]);
        const std::size_t len = lead < 0x80 ? 1 : lead < 0xE0 ? 2 : lead < 0xF0 ? 3 : 4;
        char32_t c = len == 1 ? lead : lead & (0xFFu >> (len + 1));
        for (std::size_t k = 1; k < len && i + k < s.size(); ++k) {
            c = (c << 6) | (static_cast<unsigned char>(s[i + k]) & 0x3Fu);
        }
        out.push_back(c);
        i += len;
    }
    return out;
}

std::string encode_utf8(std::u32string_view s) {
    std::string out;
    for (const char32_t c : s) {
        if (c < 0x80) {
            out += static_cast<char>(c);
        } else if (c < 0x800) {
            out += static_cast<char>(0xC0 | (c >> 6));
            out += static_cast<char>(0x80 | (c & 0x3F));
        } else if (c < 0x10000) {
            out += static_cast<char>(0xE0 | (c >> 12));
            out += static_cast<char>(0x80 | ((c >> 6) & 0x3F));
            out += static_cast<char>(0x80 | (c & 0x3F));
        } else {
            out += static_cast<char>(0xF0 | (c >> 18));
            out += static_cast<char>(0x80 | ((c >> 12) & 0x3F));
            out += static_cast<char>(0x80 | ((c >> 6) & 0x3F));
            out += static_cast<char>(0x80 | (c & 0x3F));
        }
    }
    return out;
}

// A locale whose wide character facet knows the Unicode character data.
const std::ctype<wchar_t>& unicode_ctype() {
    static const std::locale loc = [] {
        for (const char* name : {"C.UTF-8", "C.utf8", "en_US.UTF-8", "en_US.utf8"}) {
            try {
                return std::locale(name);
            } catch (const std::runtime_error&) {
                // Try the next name.
            }
        }
        return std::locale::classic();
    }();
    return std::use_facet<std::ctype<wchar_t>>(loc);
}

// Code points that the locale classifies as alphabetic, but that are not in
// the general category L: digits, letter numbers and enclosed letters.
bool is_non_letter_alphabetic(char32_t c) {
    static constexpr char32_t digit_zeros[] = {
        0x0660, 0x06F0, 0x07C0, 0x0966, 0x09E6, 0x0A66, 0x0AE6, 0x0B66,
        0x0BE6, 0x0C66, 0x0CE6, 0x0D66, 0x0DE6, 0x0E50, 0x0ED0, 0x0F20,
        0x1040, 0x1090, 0x17E0, 0x1810, 0x1946, 0x19D0, 0x1A80, 0x1A90,
        0x1B50, 0x1BB0, 0x1C40, 0x1C50, 0xA620, 0xA8D0, 0xA900, 0xA9D0,
        0xA9F0, 0xAA50, 0xABF0, 0xFF10, 0x104A0};
    static constexpr std::pair<char32_t, char32_t> ranges[] = {
        {0x0345, 0x0345},   {0x16EE, 0x16F0},   {0x2160, 0x2182},
        {0x2185, 0x2188},   {0x24B6, 0x24E9},   {0x3007, 0x3007},
        {0x3021, 0x3029},   {0x3038, 0x303A},   {0xA6E6, 0xA6EF},
        {0x10140, 0x10174}, {0x10341, 0x10341}, {0x1034A, 0x1034A},
        {0x103D1, 0x103D5}, {0x12400, 0x1246E}, {0x1D7CE, 0x1D7FF},
        {0x1F130, 0x1F149}, {0x1F150, 0x1F169}, {0x1F170, 0x1F189}};
    return std::ranges::any_of(digit_zeros,
                               [c](char32_t zero) { return zero <= c && c < zero + 10; }) ||
           std::ranges::any_of(ranges, [c](const auto& range) {
               return range.first <= c && c <= range.second;
           });
}

bool is_letter(char32_t c) {
    if (c < 0x80) {
        return (U'a' <= c && c <= U'z') || (U'A' <= c && c <= U'Z');
    }
    return unicode_ctype().is(std::ctype_base::alpha, static_cast<wchar_t>(c)) &&
           !is_non_letter_alphabetic(c);
}

// The case mappings that give more than one code point.
std::u32string special_mapping(char32_t c) {
    static constexpr std::pair<char32_t, std::u32string_view> table[] = {
        {0x00DF, U"SS"},
        {0x0130, U"i\u0307"},
        {0x0149, U"\u02BCN"},
        {0x01F0, U"J\u030C"},
        {0x0390, U"\u0399\u0308\u0301"},
        {0x03B0, U"\u03A5\u0308\u0301"},
        {0x0587, U"\u0535\u0552"},
        {0x1E96, U"H\u0331"},
        {0x1E97, U"T\u0308"},
        {0x1E98, U"W\u030A"},
        {0x1E99, U"Y\u030A"},
        {0x1E9A, U"A\u02BE"},
        {0x1F50, U"\u03A5\u0313"},
        {0x1F52, U"\u03A5\u0313\u0300"},
        {0x1F54, U"\u03A5\u0313\u0301"},
        {0x1F56, U"\u03A5\u0313\u0342"},
        {0x1FB2, U"\u1FBA\u0399"},
        {0x1FB3, U"\u0391\u0399"},
        {0x1FB4, U"\u0386\u0399"},
        {0x1FB6, U"\u0391\u0342"},
        {0x1FB7, U"\u0391\u0342\u0399"},
        {0x1FC2, U"\u1FCA\u0399"},
        {0x1FC3, U"\u0397\u0399"},
        {0x1FC4, U"\u0389\u0399"},
        {0x1FC6, U"\u0397\u0342"},
        {0x1FC7, U"\u0397\u0342\u0399"},
        {0x1FD2, U"\u0399\u0308\u0300"},
        {0x1FD3, U"\u0399\u0308\u0301"},
        {0x1FD6, U"\u0399\u0342"},
        {0x1FD7, U"\u0399\u0308\u0342"},
        {0x1FE2, U"\u03A5\u0308\u0300"},
        {0x1FE3, U"\u03A5\u0308\u0301"},
        {0x1FE4, U"\u03A1\u0313"},
        {0x1FE6, U"\u03A5\u0342"},
        {0x1FE7, U"\u03A5\u0308\u0342"},
        {0x1FF2, U"\u1FFA\u0399"},
        {0x1FF3, U"\u03A9\u0399"},
        {0x1FF4, U"\u038F\u0399"},
        {0x1FF6, U"\u03A9\u0342"},
        {0x1FF7, U"\u03A9\u0342\u0399"},
        {0xFB00, U"FF"},
        {0xFB01, U"FI"},
        {0xFB02, U"FL"},
        {0xFB03, U"FFI"},
        {0xFB04, U"FFL"},
        {0xFB05, U"ST"},
        {0xFB06, U"ST"},
        {0xFB13, U"\u0544\u0546"},
        {0xFB14, U"\u0544\u0535"},
        {0xFB15, U"\u0544\u053B"},
        {0xFB16, U"\u054E\u0546"},
        {0xFB17, U"\u0544\u053D"}};
    const auto it = std::ranges::find(table, c, [](const auto& entry) { return entry.first; });
    if (it != std::ranges::end(table)) {
        return std::u32string(it->second);
    }
    // Greek small letters with iota subscript.
    char32_t base = 0;
    if (0x1F80 <= c && c <= 0x1F87) {
        base = 0x1F08 + (c - 0x1F80);
    } else if (0x1F90 <= c && c <= 0x1F97) {
        base = 0x1F28 + (c - 0x1F90);
    } else if (0x1FA0 <= c && c <= 0x1FA7) {
        base = 0x1F68 + (c - 0x1FA0);
    }
    if (base != 0) {
        return std::u32string{base, char32_t{0x0399}};
    }
    return {};
}

// Title case letters are neither upper case nor lower case.
bool is_title_case(char32_t c) {
    return c == 0x01C5 || c == 0x01C8 || c == 0x01CB || c == 0x01F2 ||
           (0x1F88 <= c && c <= 0x1F8F) || (0x1F98 <= c && c <= 0x1F9F) ||
           (0x1FA8 <= c && c <= 0x1FAF) || c == 0x1FBC || c == 0x1FCC || c == 0x1FFC;
}

std::u32string swap_case(char32_t c) {
    if (c < 0x80) {
        return std::u32string(1, c ^ 0x20);
    }
    if (is_title_case(c)) {
        return std::u32string(1, c);
    }
    if (auto special = special_mapping(c); !special.empty()) {
        return special;
    }
    // Georgian Mkhedruli letters map to Mtavruli.
    if ((0x10D0 <= c && c <= 0x10FA) || (0x10FD <= c && c <= 0x10FF)) {
        return std::u32string(1, c + 0xBC0);
    }
    if ((0x1C90 <= c && c <= 0x1CBA) || (0x1CBD <= c && c <= 0x1CBF)) {
        return std::u32string(1, c - 0xBC0);
    }
    const auto& facet = unicode_ctype();
    const auto wide = static_cast<wchar_t>(c);
    const wchar_t lower = facet.tolower(wide);
    return std::u32string(
        1, static_cast<char32_t>(lower != wide ? lower : facet.toupper(wide)));
}

}  // namespace

/// Swaps the case of every letter of `s`: lower case becomes upper case and
/// vice versa. Characters that are not letters are kept as they are.
/// If the string contains no letters, returns the string reversed.
///
/// `s` is valid UTF-8, and so is the result. A character is a Unicode code
/// point, not a byte or a UTF-16 unit: a string without letters is reversed
/// code point by code point.
///
/// A letter is any code point of the Unicode general category L (Lu, Ll, Lt,
/// Lm, Lo), so "é" and "日" are letters. Letters that are neither upper case
/// nor lower case (such as "日") stay unchanged, but they still count as
/// letters. The case of each letter is converted on its own with the full
/// Unicode case mapping, which can give several code points: "ß" becomes "SS".
///
/// Examples:
///   solve("1234") == "4321"
///   solve("ab") == "AB"
///   solve("#a@C") == "#A@c"
std::string solve(std::string_view s) {
    std::u32string text = decode_utf8(s);
    if (std::ranges::none_of(text, is_letter)) {
        std::ranges::reverse(text);
        return encode_utf8(text);
    }
    std::u32string result;
    for (const char32_t c : text) {
        if (is_letter(c)) {
            result += swap_case(c);
        } else {
            result += c;
        }
    }
    return encode_utf8(result);
}
