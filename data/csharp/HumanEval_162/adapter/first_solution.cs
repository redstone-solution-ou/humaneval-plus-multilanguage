using System.Security.Cryptography;
using System.Text;

public static class Solution
{
    /// <summary>
    /// Returns the MD5 hash of the UTF-8 bytes of <paramref name="text"/>,
    /// as a string of 32 lowercase hexadecimal digits.
    /// </summary>
    /// <param name="text">The string to hash.</param>
    /// <returns>
    /// The MD5 hash of <paramref name="text"/>, or <c>null</c> if <paramref name="text"/> is an empty string.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.StringToMd5("Hello world") // returns "3e25960a79dbc69b674cd4ec67a72c62"
    /// </code>
    /// </example>
    public static string? StringToMd5(string text)
    {
        if (text.Length == 0)
        {
            return null;
        }

        byte[] hash = MD5.HashData(Encoding.UTF8.GetBytes(text));
        return Convert.ToHexStringLower(hash);
    }
}
