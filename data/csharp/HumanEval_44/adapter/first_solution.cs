using System.Text;

public static class Solution
{
    /// <summary>
    /// Converts the non-negative number <paramref name="x"/> to the numerical base
    /// <paramref name="toBase"/>.
    /// </summary>
    /// <param name="x">The non-negative number to convert.</param>
    /// <param name="toBase">The target base, at least 2 and less than 10.</param>
    /// <returns>The string representation of the number after the conversion.</returns>
    /// <example>
    /// <code>
    /// ChangeBase(8, 3) // returns "22"
    /// ChangeBase(8, 2) // returns "1000"
    /// ChangeBase(7, 2) // returns "111"
    /// </code>
    /// </example>
    public static string ChangeBase(long x, long toBase)
    {
        if (x == 0)
        {
            return "0";
        }

        var digits = new StringBuilder();
        while (x > 0)
        {
            digits.Insert(0, (char)('0' + x % toBase));
            x /= toBase;
        }

        return digits.ToString();
    }
}
