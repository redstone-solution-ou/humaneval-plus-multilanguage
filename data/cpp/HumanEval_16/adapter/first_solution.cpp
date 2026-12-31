#include <cstddef>
#include <cstdint>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>

namespace {

// Each step-th code point of [first, last] has the lowercase form c + delta.
struct CaseRange {
    std::int32_t first;
    std::int32_t last;
    std::int32_t step;
    std::int32_t delta;
};

constexpr CaseRange kCaseRanges[] = {
    // Latin
    {0x41, 0x5A, 1, 32}, {0xC0, 0xD6, 1, 32}, {0xD8, 0xDE, 1, 32},
    {0x100, 0x12E, 2, 1}, {0x132, 0x136, 2, 1}, {0x139, 0x147, 2, 1},
    {0x14A, 0x176, 2, 1}, {0x178, 0x178, 1, -121}, {0x179, 0x17D, 2, 1},
    {0x181, 0x181, 1, 210}, {0x182, 0x184, 2, 1}, {0x186, 0x186, 1, 206},
    {0x187, 0x187, 1, 1}, {0x189, 0x18A, 1, 205}, {0x18B, 0x18B, 1, 1},
    {0x18E, 0x18E, 1, 79}, {0x18F, 0x18F, 1, 202}, {0x190, 0x190, 1, 203},
    {0x191, 0x191, 1, 1}, {0x193, 0x193, 1, 205}, {0x194, 0x194, 1, 207},
    {0x196, 0x196, 1, 211}, {0x197, 0x197, 1, 209}, {0x198, 0x198, 1, 1},
    {0x19C, 0x19C, 1, 211}, {0x19D, 0x19D, 1, 213}, {0x19F, 0x19F, 1, 214},
    {0x1A0, 0x1A4, 2, 1}, {0x1A6, 0x1A6, 1, 218}, {0x1A7, 0x1A7, 1, 1},
    {0x1A9, 0x1A9, 1, 218}, {0x1AC, 0x1AC, 1, 1}, {0x1AE, 0x1AE, 1, 218},
    {0x1AF, 0x1AF, 1, 1}, {0x1B1, 0x1B2, 1, 217}, {0x1B3, 0x1B5, 2, 1},
    {0x1B7, 0x1B7, 1, 219}, {0x1B8, 0x1B8, 1, 1}, {0x1BC, 0x1BC, 1, 1},
    {0x1C4, 0x1C4, 1, 2}, {0x1C5, 0x1C5, 1, 1}, {0x1C7, 0x1C7, 1, 2},
    {0x1C8, 0x1C8, 1, 1}, {0x1CA, 0x1CA, 1, 2}, {0x1CB, 0x1DB, 2, 1},
    {0x1DE, 0x1EE, 2, 1}, {0x1F1, 0x1F1, 1, 2}, {0x1F2, 0x1F4, 2, 1},
    {0x1F6, 0x1F6, 1, -97}, {0x1F7, 0x1F7, 1, -56}, {0x1F8, 0x21E, 2, 1},
    {0x220, 0x220, 1, -130}, {0x222, 0x232, 2, 1}, {0x23A, 0x23A, 1, 10795},
    {0x23B, 0x23B, 1, 1}, {0x23D, 0x23D, 1, -163}, {0x23E, 0x23E, 1, 10792},
    {0x241, 0x241, 1, 1}, {0x243, 0x243, 1, -195}, {0x244, 0x244, 1, 69},
    {0x245, 0x245, 1, 71}, {0x246, 0x24E, 2, 1},
    // Greek
    {0x370, 0x372, 2, 1}, {0x376, 0x376, 1, 1}, {0x37F, 0x37F, 1, 116},
    {0x386, 0x386, 1, 38}, {0x388, 0x38A, 1, 37}, {0x38C, 0x38C, 1, 64},
    {0x38E, 0x38F, 1, 63}, {0x391, 0x3A1, 1, 32}, {0x3A3, 0x3AB, 1, 32},
    {0x3CF, 0x3CF, 1, 8}, {0x3D8, 0x3EE, 2, 1}, {0x3F4, 0x3F4, 1, -60},
    {0x3F7, 0x3F7, 1, 1}, {0x3F9, 0x3F9, 1, -7}, {0x3FA, 0x3FA, 1, 1},
    {0x3FD, 0x3FF, 1, -130},
    // Cyrillic, Armenian, Georgian, Cherokee
    {0x400, 0x40F, 1, 80}, {0x410, 0x42F, 1, 32}, {0x460, 0x480, 2, 1},
    {0x48A, 0x4BE, 2, 1}, {0x4C0, 0x4C0, 1, 15}, {0x4C1, 0x4CD, 2, 1},
    {0x4D0, 0x52E, 2, 1}, {0x531, 0x556, 1, 48}, {0x10A0, 0x10C5, 1, 7264},
    {0x10C7, 0x10C7, 1, 7264}, {0x10CD, 0x10CD, 1, 7264},
    {0x13A0, 0x13EF, 1, 38864}, {0x13F0, 0x13F5, 1, 8},
    {0x1C90, 0x1CBA, 1, -3008}, {0x1CBD, 0x1CBF, 1, -3008},
    // Latin Extended Additional, Greek Extended
    {0x1E00, 0x1E94, 2, 1}, {0x1E9E, 0x1E9E, 1, -7615}, {0x1EA0, 0x1EFE, 2, 1},
    {0x1F08, 0x1F0F, 1, -8}, {0x1F18, 0x1F1D, 1, -8}, {0x1F28, 0x1F2F, 1, -8},
    {0x1F38, 0x1F3F, 1, -8}, {0x1F48, 0x1F4D, 1, -8}, {0x1F59, 0x1F5F, 2, -8},
    {0x1F68, 0x1F6F, 1, -8}, {0x1F88, 0x1F8F, 1, -8}, {0x1F98, 0x1F9F, 1, -8},
    {0x1FA8, 0x1FAF, 1, -8}, {0x1FB8, 0x1FB9, 1, -8}, {0x1FBA, 0x1FBB, 1, -74},
    {0x1FBC, 0x1FBC, 1, -9}, {0x1FC8, 0x1FCB, 1, -86}, {0x1FCC, 0x1FCC, 1, -9},
    {0x1FD8, 0x1FD9, 1, -8}, {0x1FDA, 0x1FDB, 1, -100}, {0x1FE8, 0x1FE9, 1, -8},
    {0x1FEA, 0x1FEB, 1, -112}, {0x1FEC, 0x1FEC, 1, -7},
    {0x1FF8, 0x1FF9, 1, -128}, {0x1FFA, 0x1FFB, 1, -126},
    {0x1FFC, 0x1FFC, 1, -9},
    // Letterlike symbols, numerals, circled letters
    {0x2126, 0x2126, 1, -7517}, {0x212A, 0x212A, 1, -8383},
    {0x212B, 0x212B, 1, -8262}, {0x2132, 0x2132, 1, 28},
    {0x2160, 0x216F, 1, 16}, {0x2183, 0x2183, 1, 1}, {0x24B6, 0x24CF, 1, 26},
    // Glagolitic, Latin Extended-C, Coptic
    {0x2C00, 0x2C2F, 1, 48}, {0x2C60, 0x2C60, 1, 1},
    {0x2C62, 0x2C62, 1, -10743}, {0x2C63, 0x2C63, 1, -3814},
    {0x2C64, 0x2C64, 1, -10727}, {0x2C67, 0x2C6B, 2, 1},
    {0x2C6D, 0x2C6D, 1, -10780}, {0x2C6E, 0x2C6E, 1, -10749},
    {0x2C6F, 0x2C6F, 1, -10783}, {0x2C70, 0x2C70, 1, -10782},
    {0x2C72, 0x2C72, 1, 1}, {0x2C75, 0x2C75, 1, 1},
    {0x2C7E, 0x2C7F, 1, -10815}, {0x2C80, 0x2CE2, 2, 1},
    {0x2CEB, 0x2CED, 2, 1}, {0x2CF2, 0x2CF2, 1, 1},
    // Cyrillic Extended-B, Latin Extended-D
    {0xA640, 0xA66C, 2, 1}, {0xA680, 0xA69A, 2, 1}, {0xA722, 0xA72E, 2, 1},
    {0xA732, 0xA76E, 2, 1}, {0xA779, 0xA77B, 2, 1}, {0xA77D, 0xA77D, 1, -35332},
    {0xA77E, 0xA786, 2, 1}, {0xA78B, 0xA78B, 1, 1}, {0xA78D, 0xA78D, 1, -42280},
    {0xA790, 0xA792, 2, 1}, {0xA796, 0xA7A8, 2, 1},
    // Fullwidth Latin, Deseret, Osage, Adlam
    {0xFF21, 0xFF3A, 1, 32}, {0x10400, 0x10427, 1, 40},
    {0x104B0, 0x104D3, 1, 40}, {0x1E900, 0x1E921, 1, 34},
};

bool in_range(const CaseRange& r, std::int32_t c) {
    return c >= r.first && c <= r.last && (c - r.first) % r.step == 0;
}

std::int32_t to_lower(std::int32_t c) {
    for (const CaseRange& r : kCaseRanges) {
        if (in_range(r, c)) return c + r.delta;
    }
    return c;
}

bool is_cased(std::int32_t c) {
    for (const CaseRange& r : kCaseRanges) {
        if (in_range(r, c) || in_range(r, c - r.delta)) return true;
    }
    return c == 0xAA || c == 0xBA || c == 0xDF || c == 0x130 || c == 0x131 ||
           c == 0x138 || c == 0x149 || c == 0x17F || c == 0x390 || c == 0x3B0 ||
           c == 0x3C2 || (c >= 0x250 && c <= 0x2AF && c != 0x294);
}

bool is_case_ignorable(std::int32_t c) {
    return c == 0x27 || c == 0x2E || c == 0x3A || c == 0x5E || c == 0x60 ||
           c == 0xA8 || c == 0xAD || c == 0xAF || c == 0xB4 || c == 0xB7 ||
           c == 0xB8 || (c >= 0x2B0 && c <= 0x36F) || c == 0x384 ||
           c == 0x385 || c == 0x387 || (c >= 0x483 && c <= 0x489) ||
           (c >= 0x200B && c <= 0x200F) || c == 0x2018 || c == 0x2019 ||
           c == 0x2024 || c == 0x2027 || (c >= 0x202A && c <= 0x202E) ||
           (c >= 0x2060 && c <= 0x2064) || (c >= 0x20D0 && c <= 0x20F0) ||
           (c >= 0xFE00 && c <= 0xFE0F) || c == 0xFEFF ||
           (c >= 0x1F3FB && c <= 0x1F3FF);
}

// The capital sigma at index i ends a word.
bool is_final_sigma(const std::vector<std::int32_t>& s, std::size_t i) {
    std::size_t before = i;
    while (before > 0 && is_case_ignorable(s[before - 1])) --before;
    if (before == 0 || !is_cased(s[before - 1])) return false;
    std::size_t after = i + 1;
    while (after < s.size() && is_case_ignorable(s[after])) ++after;
    return after == s.size() || !is_cased(s[after]);
}

std::vector<std::int32_t> decode_utf8(const std::string& text) {
    std::vector<std::int32_t> result;
    std::size_t i = 0;
    while (i < text.size()) {
        const auto lead = static_cast<unsigned char>(text[i++]);
        std::int32_t c = lead;
        int extra = 0;
        if (lead >= 0xF0) {
            c = lead & 0x07;
            extra = 3;
        } else if (lead >= 0xE0) {
            c = lead & 0x0F;
            extra = 2;
        } else if (lead >= 0xC0) {
            c = lead & 0x1F;
            extra = 1;
        }
        for (; extra > 0 && i < text.size(); --extra) {
            c = (c << 6) | (static_cast<unsigned char>(text[i++]) & 0x3F);
        }
        result.push_back(c);
    }
    return result;
}

}  // namespace

/// Given a string, find out how many distinct characters (regardless of case)
/// it consists of.
///
/// The string is valid UTF-8. A character is a Unicode code point, not a byte
/// or a UTF-16 unit. Case is ignored for non-ASCII letters too: the result is
/// the number of distinct code points in the string after the full Unicode
/// lowercase conversion (so U+0130 becomes the two code points U+0069 U+0307,
/// and a capital sigma at the end of a word becomes the final sigma U+03C2).
/// The conversion does not depend on the locale.
///
/// Examples:
///   count_distinct_characters("xyzXYZ") == 3
///   count_distinct_characters("Jerry") == 4
std::int64_t count_distinct_characters(const std::string& text) {
    const std::vector<std::int32_t> chars = decode_utf8(text);
    std::set<std::int32_t> seen;
    for (std::size_t i = 0; i < chars.size(); ++i) {
        const std::int32_t c = chars[i];
        if (c == 0x130) {
            seen.insert(0x69);
            seen.insert(0x307);
        } else if (c == 0x3A3 && is_final_sigma(chars, i)) {
            seen.insert(0x3C2);
        } else {
            seen.insert(to_lower(c));
        }
    }
    return static_cast<std::int64_t>(seen.size());
}
