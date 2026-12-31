public static class Solution
{
    /// <summary>
    /// Performs a binary XOR on two strings <paramref name="a"/> and <paramref name="b"/>
    /// that consist only of the characters '1' and '0', and returns the result, also as a string.
    /// </summary>
    /// <param name="a">The first string of 1s and 0s.</param>
    /// <param name="b">The second string of 1s and 0s.</param>
    /// <returns>The binary XOR of the two inputs, as a string of 1s and 0s.</returns>
    /// <example>
    /// <code>
    /// StringXor("010", "110") // returns "100"
    /// </code>
    /// </example>
    public static string StringXor(string a, string b)
    {
        return string.Concat(a.Zip(b, (x, y) => x == y ? '0' : '1'));
    }
}
