using System.Text;

public static class Solution
{
    /// <summary>
    /// Encodes a message by swapping the case of all letters and replacing each vowel
    /// in the message with the letter that appears 2 places ahead of that vowel
    /// in the English alphabet.
    /// Assume that the message contains only letters and spaces.
    /// </summary>
    /// <param name="message">The message to encode.</param>
    /// <returns>The encoded message.</returns>
    /// <example>
    /// <code>
    /// Solution.Encode("test") // "TGST"
    /// Solution.Encode("This is a message") // "tHKS KS C MGSSCGG"
    /// </code>
    /// </example>
    public static string Encode(string message)
    {
        var result = new StringBuilder(message.Length);
        foreach (char c in message)
        {
            char swapped = SwapCase(c);
            result.Append(IsVowel(swapped) ? (char)(swapped + 2) : swapped);
        }
        return result.ToString();
    }

    private static char SwapCase(char c)
    {
        if (char.IsUpper(c))
        {
            return char.ToLowerInvariant(c);
        }
        return char.IsLower(c) ? char.ToUpperInvariant(c) : c;
    }

    private static bool IsVowel(char c) => "aeiouAEIOU".Contains(c);
}
