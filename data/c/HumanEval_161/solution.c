#include <locale.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>
#include <wctype.h>

/* Case mappings that give more than one code point. */
static const struct {
    uint32_t from;
    uint32_t to[3];
} special_case[] = {
    {0x00DF, {0x53, 0x53}},
    {0x0130, {0x69, 0x0307}},
    {0x0149, {0x02BC, 0x4E}},
    {0x01F0, {0x4A, 0x030C}},
    {0x0390, {0x0399, 0x0308, 0x0301}},
    {0x03B0, {0x03A5, 0x0308, 0x0301}},
    {0x0587, {0x0535, 0x0552}},
    {0x1E96, {0x48, 0x0331}},
    {0x1E97, {0x54, 0x0308}},
    {0x1E98, {0x57, 0x030A}},
    {0x1E99, {0x59, 0x030A}},
    {0x1E9A, {0x41, 0x02BE}},
    {0x1F50, {0x03A5, 0x0313}},
    {0x1F52, {0x03A5, 0x0313, 0x0300}},
    {0x1F54, {0x03A5, 0x0313, 0x0301}},
    {0x1F56, {0x03A5, 0x0313, 0x0342}},
    {0x1FB2, {0x1FBA, 0x0399}},
    {0x1FB3, {0x0391, 0x0399}},
    {0x1FB4, {0x0386, 0x0399}},
    {0x1FB6, {0x0391, 0x0342}},
    {0x1FB7, {0x0391, 0x0342, 0x0399}},
    {0x1FC2, {0x1FCA, 0x0399}},
    {0x1FC3, {0x0397, 0x0399}},
    {0x1FC4, {0x0389, 0x0399}},
    {0x1FC6, {0x0397, 0x0342}},
    {0x1FC7, {0x0397, 0x0342, 0x0399}},
    {0x1FD2, {0x0399, 0x0308, 0x0300}},
    {0x1FD3, {0x0399, 0x0308, 0x0301}},
    {0x1FD6, {0x0399, 0x0342}},
    {0x1FD7, {0x0399, 0x0308, 0x0342}},
    {0x1FE2, {0x03A5, 0x0308, 0x0300}},
    {0x1FE3, {0x03A5, 0x0308, 0x0301}},
    {0x1FE4, {0x03A1, 0x0313}},
    {0x1FE6, {0x03A5, 0x0342}},
    {0x1FE7, {0x03A5, 0x0308, 0x0342}},
    {0x1FF2, {0x1FFA, 0x0399}},
    {0x1FF3, {0x03A9, 0x0399}},
    {0x1FF4, {0x038F, 0x0399}},
    {0x1FF6, {0x03A9, 0x0342}},
    {0x1FF7, {0x03A9, 0x0342, 0x0399}},
    {0xFB00, {0x46, 0x46}},
    {0xFB01, {0x46, 0x49}},
    {0xFB02, {0x46, 0x4C}},
    {0xFB03, {0x46, 0x46, 0x49}},
    {0xFB04, {0x46, 0x46, 0x4C}},
    {0xFB05, {0x53, 0x54}},
    {0xFB06, {0x53, 0x54}},
    {0xFB13, {0x0544, 0x0546}},
    {0xFB14, {0x0544, 0x0535}},
    {0xFB15, {0x0544, 0x053B}},
    {0xFB16, {0x054E, 0x0546}},
    {0xFB17, {0x0544, 0x053D}},
};

/* Digits, numerals, marks and symbols that iswalpha can accept,
   although they are not letters. */
static const uint32_t non_letters[][2] = {
    {0x0345, 0x0345}, {0x05B0, 0x05C7}, {0x0610, 0x061A}, {0x064B, 0x0669},
    {0x0670, 0x0670}, {0x06D6, 0x06DC}, {0x06E1, 0x06E4}, {0x06E7, 0x06E8},
    {0x06ED, 0x06ED}, {0x06F0, 0x06F9}, {0x07C0, 0x07C9}, {0x0900, 0x0903},
    {0x093A, 0x093B}, {0x093E, 0x094F}, {0x0955, 0x0957}, {0x0962, 0x0963},
    {0x0966, 0x096F}, {0x09E6, 0x09EF}, {0x0A66, 0x0A6F}, {0x0AE6, 0x0AEF},
    {0x0B66, 0x0B6F}, {0x0BE6, 0x0BEF}, {0x0C66, 0x0C6F}, {0x0CE6, 0x0CEF},
    {0x0D66, 0x0D6F}, {0x0DE6, 0x0DEF}, {0x0E31, 0x0E31}, {0x0E34, 0x0E3A},
    {0x0E4D, 0x0E4D}, {0x0E50, 0x0E59}, {0x0ED0, 0x0ED9}, {0x0F20, 0x0F29},
    {0x1040, 0x1049}, {0x1090, 0x1099}, {0x16EE, 0x16F0}, {0x17E0, 0x17E9},
    {0x1810, 0x1819}, {0x1946, 0x194F}, {0x19D0, 0x19D9}, {0x1A80, 0x1A89},
    {0x1A90, 0x1A99}, {0x1B50, 0x1B59}, {0x1BB0, 0x1BB9}, {0x1C40, 0x1C49},
    {0x1C50, 0x1C59}, {0x2160, 0x2182}, {0x2185, 0x2188}, {0x24B6, 0x24E9},
    {0x3007, 0x3007}, {0x3021, 0x3029}, {0x3038, 0x303A}, {0xA620, 0xA629},
    {0xA6E6, 0xA6EF}, {0xA8D0, 0xA8D9}, {0xA900, 0xA909}, {0xA9D0, 0xA9D9},
    {0xA9F0, 0xA9F9}, {0xAA50, 0xAA59}, {0xABF0, 0xABF9}, {0xFF10, 0xFF19},
    {0x10140, 0x10174}, {0x104A0, 0x104A9}, {0x1D7CE, 0x1D7FF},
    {0x1E950, 0x1E959}, {0x1F130, 0x1F149}, {0x1F150, 0x1F169},
    {0x1F170, 0x1F189},
};

static bool is_letter(uint32_t c)
{
    if (c < 0x80)
        return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
    for (size_t i = 0; i < sizeof non_letters / sizeof non_letters[0]; i++)
        if (c >= non_letters[i][0] && c <= non_letters[i][1])
            return false;
    return iswalpha((wint_t)c) != 0;
}

static bool is_titlecase(uint32_t c)
{
    return c == 0x01C5 || c == 0x01C8 || c == 0x01CB || c == 0x01F2 ||
           (c >= 0x1F88 && c <= 0x1F8F) || (c >= 0x1F98 && c <= 0x1F9F) ||
           (c >= 0x1FA8 && c <= 0x1FAF) ||
           c == 0x1FBC || c == 0x1FCC || c == 0x1FFC;
}

/* Writes the letter c with its case reversed; returns the number of code points. */
static size_t swap_case(uint32_t c, uint32_t out[3])
{
    out[0] = c;
    if (c < 0x80) {
        out[0] = c ^ 0x20;
        return 1;
    }
    if (is_titlecase(c))
        return 1;
    for (size_t i = 0; i < sizeof special_case / sizeof special_case[0]; i++) {
        if (special_case[i].from == c) {
            size_t n = 0;
            while (n < 3 && special_case[i].to[n] != 0) {
                out[n] = special_case[i].to[n];
                n++;
            }
            return n;
        }
    }
    /* Greek small letters with iota subscript */
    if (c >= 0x1F80 && c <= 0x1FA7) {
        uint32_t base = c < 0x1F90 ? 0x1F08 : c < 0x1FA0 ? 0x1F28 : 0x1F68;
        out[0] = base + (c & 7);
        out[1] = 0x0399;
        return 2;
    }
    uint32_t lower = (uint32_t)towlower((wint_t)c);
    out[0] = lower != c ? lower : (uint32_t)towupper((wint_t)c);
    return 1;
}

static size_t sequence_length(unsigned char lead)
{
    return lead < 0x80 ? 1 : lead < 0xE0 ? 2 : lead < 0xF0 ? 3 : 4;
}

static uint32_t decode(const char *p, size_t n)
{
    unsigned char lead = (unsigned char)p[0];
    if (n == 1)
        return lead;
    uint32_t c = lead & (0x7Fu >> n);
    for (size_t i = 1; i < n; i++)
        c = (c << 6) | ((unsigned char)p[i] & 0x3Fu);
    return c;
}

static size_t encode(uint32_t c, char *p)
{
    if (c < 0x80) {
        p[0] = (char)c;
        return 1;
    }
    if (c < 0x800) {
        p[0] = (char)(0xC0 | (c >> 6));
        p[1] = (char)(0x80 | (c & 0x3F));
        return 2;
    }
    if (c < 0x10000) {
        p[0] = (char)(0xE0 | (c >> 12));
        p[1] = (char)(0x80 | ((c >> 6) & 0x3F));
        p[2] = (char)(0x80 | (c & 0x3F));
        return 3;
    }
    p[0] = (char)(0xF0 | (c >> 18));
    p[1] = (char)(0x80 | ((c >> 12) & 0x3F));
    p[2] = (char)(0x80 | ((c >> 6) & 0x3F));
    p[3] = (char)(0x80 | (c & 0x3F));
    return 4;
}

/* Selects a UTF-8 character type locale; returns a copy of the old name. */
static char *enter_utf8_locale(void)
{
    static const char *const names[] = {"C.UTF-8", "C.utf8", "en_US.UTF-8"};
    const char *current = setlocale(LC_CTYPE, NULL);
    char *saved = NULL;
    if (current != NULL) {
        size_t size = strlen(current) + 1;
        saved = malloc(size);
        if (saved != NULL)
            memcpy(saved, current, size);
    }
    for (size_t i = 0; i < sizeof names / sizeof names[0]; i++)
        if (setlocale(LC_CTYPE, names[i]) != NULL)
            break;
    return saved;
}

/*
 * You are given a string s, as NUL-terminated, valid UTF-8.
 * If a character of s is a letter, reverse its case from lower to upper or
 * vice versa, otherwise keep it as it is.
 * If the string contains no letters, reverse the string.
 * The function should return the resulting string.
 *
 * A character is a Unicode code point, not a byte: the string is reversed by
 * code points, and the result is valid UTF-8 too.
 * A letter is any Unicode letter (general category L*), so non-ASCII letters
 * count. Letters without case (for example CJK ideographs) and titlecase
 * letters stay as they are, but they are still letters. Each letter is
 * converted on its own, with the full Unicode case mapping, which can give
 * more than one character (for example "ß" becomes "SS").
 *
 * The result is a NUL-terminated string allocated with malloc; the caller
 * frees it. The argument is not modified.
 *
 * Examples:
 *   solve("1234") returns "4321"
 *   solve("ab")   returns "AB"
 *   solve("#a@C") returns "#A@c"
 */
char *solve(const char *s)
{
    size_t len = strlen(s);
    /* A case mapping makes the text at most three times longer. */
    char *result = malloc(4 * len + 1);
    if (result == NULL)
        return NULL;

    char *saved = enter_utf8_locale();
    bool has_letter = false;
    size_t out = 0;
    for (size_t i = 0; i < len;) {
        size_t n = sequence_length((unsigned char)s[i]);
        if (n > len - i)
            n = len - i;
        uint32_t c = decode(s + i, n);
        if (is_letter(c)) {
            uint32_t mapped[3];
            size_t count = swap_case(c, mapped);
            has_letter = true;
            for (size_t k = 0; k < count; k++)
                out += encode(mapped[k], result + out);
        } else {
            memcpy(result + out, s + i, n);
            out += n;
        }
        i += n;
    }
    if (saved != NULL) {
        setlocale(LC_CTYPE, saved);
        free(saved);
    }

    if (!has_letter) {
        out = len;
        for (size_t i = 0; i < len;) {
            size_t n = sequence_length((unsigned char)s[i]);
            if (n > len - i)
                n = len - i;
            memcpy(result + len - i - n, s + i, n);
            i += n;
        }
    }
    result[out] = '\0';
    return result;
}
