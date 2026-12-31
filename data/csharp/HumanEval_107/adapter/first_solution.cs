public static class Solution
{
    /// <summary>
    /// Given a positive integer <paramref name="n"/>, returns the number of even and the number of odd
    /// integer palindromes that fall within the range from 1 to <paramref name="n"/>, inclusive.
    /// </summary>
    /// <param name="n">The inclusive upper bound of the range, with 1 &lt;= n &lt;= 1000.</param>
    /// <returns>
    /// A tuple that holds the number of even and the number of odd integer palindromes, in this order.
    /// </returns>
    /// <example>
    /// Example 1:
    /// <code>
    /// EvenOddPalindrome(3) // returns (1, 2)
    /// </code>
    /// The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.
    ///
    /// Example 2:
    /// <code>
    /// EvenOddPalindrome(12) // returns (4, 6)
    /// </code>
    /// The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even, and six of them are odd.
    /// </example>
    public static (long Even, long Odd) EvenOddPalindrome(long n)
    {
        long even = 0;
        long odd = 0;

        for (long i = 1; i <= n; i++)
        {
            if (!IsPalindrome(i))
            {
                continue;
            }

            if (i % 2 == 0)
            {
                even++;
            }
            else
            {
                odd++;
            }
        }

        return (even, odd);
    }

    private static bool IsPalindrome(long value)
    {
        long reversed = 0;
        for (long rest = value; rest > 0; rest /= 10)
        {
            reversed = reversed * 10 + rest % 10;
        }

        return reversed == value;
    }
}
