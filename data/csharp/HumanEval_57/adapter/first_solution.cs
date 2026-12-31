public static class Solution
{
    /// <summary>
    /// Returns <c>true</c> if the elements of the list are monotonically increasing or decreasing,
    /// and <c>false</c> otherwise.
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.Monotonic([1, 2, 4, 20])   // true
    /// Solution.Monotonic([1, 20, 4, 10])  // false
    /// Solution.Monotonic([4, 1, 0, -10])  // true
    /// </code>
    /// </example>
    public static bool Monotonic(IReadOnlyList<long> numbers)
    {
        bool increasing = true;
        bool decreasing = true;

        for (int i = 1; i < numbers.Count; i++)
        {
            if (numbers[i] < numbers[i - 1])
            {
                increasing = false;
            }
            else if (numbers[i] > numbers[i - 1])
            {
                decreasing = false;
            }
        }

        return increasing || decreasing;
    }
}
