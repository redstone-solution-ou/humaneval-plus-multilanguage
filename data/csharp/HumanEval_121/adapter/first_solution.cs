public static class Solution
{
    /// <summary>
    /// Given a non-empty array of integers, returns the sum of all of the odd elements
    /// that are in even positions (positions are zero-based indices).
    /// </summary>
    /// <param name="numbers">A non-empty array of integers.</param>
    /// <returns>The sum of the odd elements at even indices, or 0 if there are none.</returns>
    /// <example>
    /// <code>
    /// Solution.SumOddElementsAtEvenPositions([5, 8, 7, 1])       // returns 12
    /// Solution.SumOddElementsAtEvenPositions([3, 3, 3, 3, 3])    // returns 9
    /// Solution.SumOddElementsAtEvenPositions([30, 13, 24, 321])  // returns 0
    /// </code>
    /// </example>
    public static long SumOddElementsAtEvenPositions(long[] numbers)
    {
        long sum = 0;
        for (int i = 0; i < numbers.Length; i += 2)
        {
            // The remainder of a negative odd number is -1, so compare with 0.
            if (numbers[i] % 2 != 0)
            {
                sum += numbers[i];
            }
        }
        return sum;
    }
}
