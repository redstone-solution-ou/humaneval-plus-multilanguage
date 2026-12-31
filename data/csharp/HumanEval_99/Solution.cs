using System.Globalization;
using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns the integer closest to the number represented by <paramref name="value"/>.
    /// If the number is equidistant from two integers, it is rounded away from zero.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Rounding away from zero means that if the given number is equidistant from two
    /// integers, the one to return is the one that is the farthest from zero. For example,
    /// <c>ClosestInteger("14.5")</c> should return <c>15</c> and
    /// <c>ClosestInteger("-14.5")</c> should return <c>-15</c>.
    /// </para>
    /// </remarks>
    /// <param name="value">The string representation of a number.</param>
    /// <returns>The closest integer, with ties rounded away from zero.</returns>
    /// <example>
    /// <code>
    /// ClosestInteger("10")   // returns 10
    /// ClosestInteger("15.3") // returns 15
    /// </code>
    /// </example>
    public static BigInteger ClosestInteger(string value)
    {
        // The decimal text is read exactly: no precision is lost for long numbers.
        string text = value.Trim().Replace("_", "");
        int pos = 0;
        bool negative = false;
        if (pos < text.Length && (text[pos] == '+' || text[pos] == '-'))
        {
            negative = text[pos] == '-';
            pos++;
        }

        BigInteger digits = BigInteger.Zero;
        long scale = 0; // number of digits after the decimal point
        bool seenPoint = false;
        for (; pos < text.Length; pos++)
        {
            char ch = text[pos];
            if (ch >= '0' && ch <= '9')
            {
                digits = digits * 10 + (ch - '0');
                if (seenPoint)
                {
                    scale++;
                }
            }
            else if (ch == '.' && !seenPoint)
            {
                seenPoint = true;
            }
            else
            {
                break;
            }
        }

        if (pos < text.Length)
        {
            if (text[pos] != 'e' && text[pos] != 'E')
            {
                throw new FormatException($"Not a number: {value}");
            }
            scale -= long.Parse(text.Substring(pos + 1), NumberStyles.AllowLeadingSign, CultureInfo.InvariantCulture);
        }

        BigInteger magnitude;
        if (scale <= 0)
        {
            magnitude = digits * BigInteger.Pow(10, checked((int)-scale));
        }
        else
        {
            BigInteger divisor = BigInteger.Pow(10, checked((int)scale));
            BigInteger remainder;
            magnitude = BigInteger.DivRem(digits, divisor, out remainder);
            if (remainder * 2 >= divisor)
            {
                magnitude += 1;
            }
        }

        return negative ? -magnitude : magnitude;
    }
}
