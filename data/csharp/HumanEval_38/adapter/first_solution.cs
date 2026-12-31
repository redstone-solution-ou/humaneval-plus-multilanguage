using System.Text;

public static class Solution
{
    /// <summary>
    /// Returns the string encoded by cycling groups of three characters.
    /// </summary>
    /// <param name="s">The string to encode.</param>
    /// <returns>The encoded string.</returns>
    public static string EncodeCyclic(string s)
    {
        var result = new StringBuilder(s.Length);

        // Split the string into groups of three characters.
        for (int i = 0; i < s.Length; i += 3)
        {
            if (i + 3 <= s.Length)
            {
                // Cycle the characters of a full group.
                result.Append(s[i + 1]).Append(s[i + 2]).Append(s[i]);
            }
            else
            {
                // A group with fewer than three characters stays unchanged.
                result.Append(s, i, s.Length - i);
            }
        }

        return result.ToString();
    }

    /// <summary>
    /// Takes as input a string encoded with the <see cref="EncodeCyclic"/> method
    /// and returns the decoded string.
    /// </summary>
    /// <param name="s">A string encoded with <see cref="EncodeCyclic"/>.</param>
    /// <returns>The decoded string.</returns>
    public static string DecodeCyclic(string s)
    {
        var result = new StringBuilder(s.Length);

        for (int i = 0; i < s.Length; i += 3)
        {
            if (i + 3 <= s.Length)
            {
                // The last character of an encoded group was its first one.
                result.Append(s[i + 2]).Append(s[i]).Append(s[i + 1]);
            }
            else
            {
                result.Append(s, i, s.Length - i);
            }
        }

        return result.ToString();
    }
}
