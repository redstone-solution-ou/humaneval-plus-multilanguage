using System.Globalization;
using System.Text;

public static class Solution
{
    /// <summary>
    /// Flips the case of each character of a string: lowercase characters become
    /// uppercase, and uppercase characters become lowercase.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit.
    /// The conversion uses the full, culture-independent Unicode case mappings, so one
    /// character can become several (for example, "ß" becomes "SS"), and an uppercase
    /// "Σ" at the end of a word becomes the final form "ς". Characters that are neither
    /// lowercase nor uppercase, including titlecase characters such as "ǅ", stay unchanged.
    /// </remarks>
    /// <param name="text">The string to convert.</param>
    /// <returns>The string with the case of each character flipped.</returns>
    /// <example>
    /// <code>
    /// Solution.FlipCase("Hello") // "hELLO"
    /// </code>
    /// </example>
    public static string FlipCase(string text)
    {
        Rune[] runes = text.EnumerateRunes().ToArray();
        var result = new StringBuilder(text.Length);

        for (int i = 0; i < runes.Length; i++)
        {
            Rune rune = runes[i];
            if (Rune.GetUnicodeCategory(rune) == UnicodeCategory.TitlecaseLetter)
            {
                result.Append(rune.ToString());
            }
            else if (rune.Value == 0x03A3)
            {
                result.Append(IsFinalSigma(runes, i) ? '\u03C2' : '\u03C3');
            }
            else if (SpecialMapping(rune.Value) is string special)
            {
                result.Append(special);
            }
            else
            {
                Rune lower = Rune.ToLowerInvariant(rune);
                Rune flipped = lower != rune ? lower : Rune.ToUpperInvariant(rune);
                result.Append(flipped.ToString());
            }
        }

        return result.ToString();
    }

    // A sigma is final when a cased character precedes it and none follows it,
    // ignoring the case-ignorable characters in between.
    private static bool IsFinalSigma(Rune[] runes, int index)
    {
        int before = index - 1;
        while (before >= 0 && IsCaseIgnorable(runes[before]))
        {
            before--;
        }
        if (before < 0 || !IsCased(runes[before]))
        {
            return false;
        }

        int after = index + 1;
        while (after < runes.Length && IsCaseIgnorable(runes[after]))
        {
            after++;
        }
        return after == runes.Length || !IsCased(runes[after]);
    }

    private static bool IsCased(Rune rune)
    {
        return Rune.GetUnicodeCategory(rune) is UnicodeCategory.UppercaseLetter
                or UnicodeCategory.LowercaseLetter
                or UnicodeCategory.TitlecaseLetter
            || rune.Value is 0x00AA or 0x00BA
                or (>= 0x2160 and <= 0x217F)
                or (>= 0x24B6 and <= 0x24E9)
                or (>= 0x1F130 and <= 0x1F149)
                or (>= 0x1F150 and <= 0x1F169)
                or (>= 0x1F170 and <= 0x1F189);
    }

    private static bool IsCaseIgnorable(Rune rune)
    {
        return Rune.GetUnicodeCategory(rune) is UnicodeCategory.NonSpacingMark
                or UnicodeCategory.EnclosingMark
                or UnicodeCategory.Format
                or UnicodeCategory.ModifierLetter
                or UnicodeCategory.ModifierSymbol
            || rune.Value is 0x0027 or 0x002E or 0x003A or 0x00B7 or 0x0387
                or 0x055F or 0x05F4 or 0x2018 or 0x2019 or 0x2024 or 0x2027
                or 0xFE13 or 0xFE52 or 0xFE55 or 0xFF07 or 0xFF0E or 0xFF1A;
    }

    // The flipped form of the characters that the simple invariant mappings
    // of .NET do not cover, or null for the other characters.
    private static string? SpecialMapping(int value) => value switch
    {
        // Uppercase to lowercase.
        0x0130 => "i\u0307",
        0x1E9E => "\u00DF",
        0x2126 => "\u03C9",
        0x212A => "k",
        0x212B => "\u00E5",

        // Lowercase to uppercase.
        0x00B5 => "\u039C",
        0x00DF => "SS",
        0x0131 => "I",
        0x0149 => "\u02BCN",
        0x017F => "S",
        0x01F0 => "J\u030C",
        0x0390 => "\u0399\u0308\u0301",
        0x03B0 => "\u03A5\u0308\u0301",
        0x0587 => "\u0535\u0552",
        0x1E96 => "H\u0331",
        0x1E97 => "T\u0308",
        0x1E98 => "W\u030A",
        0x1E99 => "Y\u030A",
        0x1E9A => "A\u02BE",
        0x1F50 => "\u03A5\u0313",
        0x1F52 => "\u03A5\u0313\u0300",
        0x1F54 => "\u03A5\u0313\u0301",
        0x1F56 => "\u03A5\u0313\u0342",
        >= 0x1F80 and <= 0x1F87 => (char)(value - 0x1F80 + 0x1F08) + "\u0399",
        >= 0x1F90 and <= 0x1F97 => (char)(value - 0x1F90 + 0x1F28) + "\u0399",
        >= 0x1FA0 and <= 0x1FA7 => (char)(value - 0x1FA0 + 0x1F68) + "\u0399",
        0x1FB2 => "\u1FBA\u0399",
        0x1FB3 => "\u0391\u0399",
        0x1FB4 => "\u0386\u0399",
        0x1FB6 => "\u0391\u0342",
        0x1FB7 => "\u0391\u0342\u0399",
        0x1FBE => "\u0399",
        0x1FC2 => "\u1FCA\u0399",
        0x1FC3 => "\u0397\u0399",
        0x1FC4 => "\u0389\u0399",
        0x1FC6 => "\u0397\u0342",
        0x1FC7 => "\u0397\u0342\u0399",
        0x1FD2 => "\u0399\u0308\u0300",
        0x1FD3 => "\u0399\u0308\u0301",
        0x1FD6 => "\u0399\u0342",
        0x1FD7 => "\u0399\u0308\u0342",
        0x1FE2 => "\u03A5\u0308\u0300",
        0x1FE3 => "\u03A5\u0308\u0301",
        0x1FE4 => "\u03A1\u0313",
        0x1FE6 => "\u03A5\u0342",
        0x1FE7 => "\u03A5\u0308\u0342",
        0x1FF2 => "\u1FFA\u0399",
        0x1FF3 => "\u03A9\u0399",
        0x1FF4 => "\u038F\u0399",
        0x1FF6 => "\u03A9\u0342",
        0x1FF7 => "\u03A9\u0342\u0399",
        0xFB00 => "FF",
        0xFB01 => "FI",
        0xFB02 => "FL",
        0xFB03 => "FFI",
        0xFB04 => "FFL",
        0xFB05 => "ST",
        0xFB06 => "ST",
        0xFB13 => "\u0544\u0546",
        0xFB14 => "\u0544\u0535",
        0xFB15 => "\u0544\u053B",
        0xFB16 => "\u054E\u0546",
        0xFB17 => "\u0544\u053D",
        _ => null,
    };
}
