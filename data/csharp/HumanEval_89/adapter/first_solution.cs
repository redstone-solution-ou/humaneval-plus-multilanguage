public static class Solution
{
    /// <summary>
    /// Encrypts a string by rotating the alphabet.
    /// The alphabet is rotated so that each letter shifts down by two multiplied by two places
    /// (four places), wrapping around from 'z' to 'a'.
    /// Only the lowercase letters 'a' to 'z' are shifted; all other characters stay unchanged.
    /// </summary>
    /// <param name="s">The string to encrypt.</param>
    /// <returns>The encrypted string.</returns>
    /// <example>
    /// <code>
    /// Solution.Encrypt("hi")        // returns "lm"
    /// Solution.Encrypt("asdfghjkl") // returns "ewhjklnop"
    /// Solution.Encrypt("gf")        // returns "kj"
    /// Solution.Encrypt("et")        // returns "ix"
    /// </code>
    /// </example>
    public static string Encrypt(string s)
    {
        var chars = s.ToCharArray();
        for (var i = 0; i < chars.Length; i++)
        {
            chars[i] = Shift(chars[i]);
        }

        return new string(chars);
    }

    private static char Shift(char c)
    {
        const int Offset = 2 * 2;
        return c is >= 'a' and <= 'z'
            ? (char)('a' + (c - 'a' + Offset) % 26)
            : c;
    }
}
