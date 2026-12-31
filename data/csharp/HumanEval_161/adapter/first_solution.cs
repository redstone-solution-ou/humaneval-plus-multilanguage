using System.Globalization;
using System.Text;

public static class Solution
{
    /// <summary>
    /// Swaps the case of every letter of <paramref name="s"/>: a lowercase letter becomes
    /// uppercase and an uppercase letter becomes lowercase. Every other character stays as it is.
    /// If the string contains no letters, returns the string reversed instead.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit: a surrogate pair
    /// is one character, and reversing the string must keep it intact.
    /// </para>
    /// <para>
    /// A letter is a code point of one of the Unicode letter categories (Lu, Ll, Lt, Lm, Lo).
    /// A letter that is neither uppercase nor lowercase (for example '中') stays as it is, but it
    /// still counts as a letter. Case conversion is culture-independent, is applied to each
    /// character on its own, and uses the full Unicode case mappings, so one letter can become
    /// several characters (for example "ß" becomes "SS").
    /// </para>
    /// </remarks>
    /// <example>
    /// <code>
    /// Solve("1234") == "4321"
    /// Solve("ab") == "AB"
    /// Solve("#a@C") == "#A@c"
    /// </code>
    /// </example>
    /// <param name="s">The string to transform.</param>
    /// <returns>The resulting string.</returns>
    public static string Solve(string s)
    {
        var runes = new List<Rune>();
        bool hasLetter = false;
        foreach (Rune rune in s.EnumerateRunes())
        {
            runes.Add(rune);
            hasLetter |= Rune.IsLetter(rune);
        }

        var result = new StringBuilder(s.Length);
        if (hasLetter)
        {
            foreach (Rune rune in runes)
            {
                result.Append(SwapCase(rune));
            }
        }
        else
        {
            for (int i = runes.Count - 1; i >= 0; i--)
            {
                result.Append(runes[i].ToString());
            }
        }

        return result.ToString();
    }

    private static string SwapCase(Rune rune)
    {
        if (SpecialMappings.TryGetValue(rune.Value, out string? mapped))
        {
            return mapped;
        }

        int value = rune.Value;

        // Greek small letters with iota subscript: the capital letter, then a capital iota.
        if (value is >= 0x1F80 and <= 0x1F87)
        {
            return (char)(value - 0x1F80 + 0x1F08) + "\u0399";
        }
        if (value is >= 0x1F90 and <= 0x1F97)
        {
            return (char)(value - 0x1F90 + 0x1F28) + "\u0399";
        }
        if (value is >= 0x1FA0 and <= 0x1FA7)
        {
            return (char)(value - 0x1FA0 + 0x1F68) + "\u0399";
        }

        return Rune.GetUnicodeCategory(rune) switch
        {
            UnicodeCategory.LowercaseLetter => Rune.ToUpperInvariant(rune).ToString(),
            UnicodeCategory.UppercaseLetter => Rune.ToLowerInvariant(rune).ToString(),
            _ => rune.ToString(),
        };
    }

    // Mappings that the simple invariant case conversion of .NET does not provide.
    private static readonly Dictionary<int, string> SpecialMappings = new()
    {
        [0x0130] = "i\u0307",
        [0x0131] = "I",
        [0x017F] = "S",
        [0x1E9E] = "\u00DF",
        [0x212A] = "k",
        [0x00DF] = "SS",
        [0x0149] = "\u02BCN",
        [0x01F0] = "J\u030C",
        [0x0390] = "\u0399\u0308\u0301",
        [0x03B0] = "\u03A5\u0308\u0301",
        [0x0587] = "\u0535\u0552",
        [0x1E96] = "H\u0331",
        [0x1E97] = "T\u0308",
        [0x1E98] = "W\u030A",
        [0x1E99] = "Y\u030A",
        [0x1E9A] = "A\u02BE",
        [0x1F50] = "\u03A5\u0313",
        [0x1F52] = "\u03A5\u0313\u0300",
        [0x1F54] = "\u03A5\u0313\u0301",
        [0x1F56] = "\u03A5\u0313\u0342",
        [0x1FB2] = "\u1FBA\u0399",
        [0x1FB3] = "\u0391\u0399",
        [0x1FB4] = "\u0386\u0399",
        [0x1FB6] = "\u0391\u0342",
        [0x1FB7] = "\u0391\u0342\u0399",
        [0x1FC2] = "\u1FCA\u0399",
        [0x1FC3] = "\u0397\u0399",
        [0x1FC4] = "\u0389\u0399",
        [0x1FC6] = "\u0397\u0342",
        [0x1FC7] = "\u0397\u0342\u0399",
        [0x1FD2] = "\u0399\u0308\u0300",
        [0x1FD3] = "\u0399\u0308\u0301",
        [0x1FD6] = "\u0399\u0342",
        [0x1FD7] = "\u0399\u0308\u0342",
        [0x1FE2] = "\u03A5\u0308\u0300",
        [0x1FE3] = "\u03A5\u0308\u0301",
        [0x1FE4] = "\u03A1\u0313",
        [0x1FE6] = "\u03A5\u0342",
        [0x1FE7] = "\u03A5\u0308\u0342",
        [0x1FF2] = "\u1FFA\u0399",
        [0x1FF3] = "\u03A9\u0399",
        [0x1FF4] = "\u038F\u0399",
        [0x1FF6] = "\u03A9\u0342",
        [0x1FF7] = "\u03A9\u0342\u0399",
        [0xFB00] = "FF",
        [0xFB01] = "FI",
        [0xFB02] = "FL",
        [0xFB03] = "FFI",
        [0xFB04] = "FFL",
        [0xFB05] = "ST",
        [0xFB06] = "ST",
        [0xFB13] = "\u0544\u0546",
        [0xFB14] = "\u0544\u0535",
        [0xFB15] = "\u0544\u053B",
        [0xFB16] = "\u054E\u0546",
        [0xFB17] = "\u0544\u053D",
    };
}
