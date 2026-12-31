using System.Text;

public static class Solution
{
    private static readonly (long Value, string Symbol)[] Numerals =
    {
        (1000, "m"), (900, "cm"), (500, "d"), (400, "cd"),
        (100, "c"), (90, "xc"), (50, "l"), (40, "xl"),
        (10, "x"), (9, "ix"), (5, "v"), (4, "iv"), (1, "i"),
    };

    /// <summary>
    /// Given a positive integer, returns its Roman numeral equivalent as a lowercase string.
    /// </summary>
    /// <param name="number">The integer to convert, with 1 &lt;= number &lt;= 1000.</param>
    /// <returns>The Roman numeral of <paramref name="number"/>, in lowercase.</returns>
    /// <example>
    /// <code>
    /// IntToMiniRoman(19) // "xix"
    /// IntToMiniRoman(152) // "clii"
    /// IntToMiniRoman(426) // "cdxxvi"
    /// </code>
    /// </example>
    public static string IntToMiniRoman(long number)
    {
        var result = new StringBuilder();
        foreach (var (value, symbol) in Numerals)
        {
            while (number >= value)
            {
                result.Append(symbol);
                number -= value;
            }
        }
        return result.ToString();
    }
}
