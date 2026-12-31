public static class Solution
{
    /// <summary>
    /// Evaluates whether the given number <paramref name="n"/> can be written as
    /// the sum of exactly 4 positive even numbers.
    /// </summary>
    /// <param name="n">The number to evaluate.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="n"/> is the sum of exactly 4 positive even numbers;
    /// otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// IsEqualToSumEven(4) == false
    /// IsEqualToSumEven(6) == false
    /// IsEqualToSumEven(8) == true
    /// </code>
    /// </example>
    public static bool IsEqualToSumEven(long n)
    {
        // The smallest such sum is 2 + 2 + 2 + 2 = 8, and any larger even number
        // is reached by increasing one of the terms.
        return n >= 8 && n % 2 == 0;
    }
}
