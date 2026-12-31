public static class Solution
{
    /// <summary>
    /// Determines whether the length of a string is a prime number.
    /// </summary>
    /// <param name="text">The string whose length is checked.</param>
    /// <returns>
    /// <c>true</c> if the length of <paramref name="text"/> is a prime number; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.PrimeLength("Hello")   // true
    /// Solution.PrimeLength("abcdcba") // true
    /// Solution.PrimeLength("kittens") // true
    /// Solution.PrimeLength("orange")  // false
    /// </code>
    /// </example>
    public static bool PrimeLength(string text)
    {
        return IsPrime(text.Length);
    }

    private static bool IsPrime(int number)
    {
        if (number < 2)
        {
            return false;
        }

        for (int divisor = 2; divisor <= number / divisor; divisor++)
        {
            if (number % divisor == 0)
            {
                return false;
            }
        }

        return true;
    }
}
