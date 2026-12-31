using System.Text;

public static class Solution
{
    /// <summary>
    /// Returns the encoded string, made by shifting every character by 5 in the alphabet.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit.
    /// Each character with code point <c>c</c> becomes the lowercase letter at the
    /// 0-based alphabet position <c>(c + 5 - 'a') mod 26</c>, where the result of
    /// <c>mod</c> is always in the range 0 to 25.
    /// </remarks>
    public static string EncodeShift(string s)
    {
        var sb = new StringBuilder(s.Length);
        foreach (Rune ch in s.EnumerateRunes())
        {
            int position = (((ch.Value + 5 - 'a') % 26) + 26) % 26;
            sb.Append((char)('a' + position));
        }
        return sb.ToString();
    }

    /// <summary>
    /// Takes as input a string encoded with <see cref="EncodeShift"/> and returns the decoded string.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit: a surrogate
    /// pair is one character, and it gives one character of the result.
    /// The input can also hold characters other than 'a' to 'z'. The same rule applies to
    /// every character: the code point <c>c</c> becomes the lowercase letter at the 0-based
    /// alphabet position <c>(c - 5 - 'a') mod 26</c>, where the result of <c>mod</c> is
    /// always in the range 0 to 25.
    /// </remarks>
    /// <example>
    /// <code>
    /// DecodeShift("fgh")        // "abc"
    /// DecodeShift("clknfxdnox") // "xgfiasyijs"
    /// </code>
    /// </example>
    public static string DecodeShift(string s)
    {
        var sb = new StringBuilder(s.Length);
        foreach (Rune ch in s.EnumerateRunes())
        {
            int position = (((ch.Value - 5 - 'a') % 26) + 26) % 26;
            sb.Append((char)('a' + position));
        }
        return sb.ToString();
    }
}
