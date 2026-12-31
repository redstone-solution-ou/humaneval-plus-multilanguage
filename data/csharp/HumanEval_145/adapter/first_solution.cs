public static class Solution
{
    /// <summary>
    /// Sorts the given list of integers in ascending order according to the
    /// sum of their digits, and returns the result as a new list.
    /// </summary>
    /// <remarks>
    /// Note: if there are several items with the same sum of their digits,
    /// order them based on their index in the original list.
    /// </remarks>
    /// <example>
    /// For example:
    /// <code>
    /// OrderByPoints([1, 11, -1, -11, -12]) // returns [-1, -11, 1, -12, 11]
    /// OrderByPoints([])                    // returns []
    /// </code>
    /// </example>
    public static List<long> OrderByPoints(List<long> nums)
    {
        // OrderBy is a stable sort, so ties keep their original order.
        return nums.OrderBy(DigitSum).ToList();
    }

    // The leading digit of a negative number carries the minus sign:
    // the digits of -12 are -1 and 2.
    private static long DigitSum(long n)
    {
        bool negative = n < 0;
        long sum = 0;
        while (n != 0)
        {
            long digit = Math.Abs(n % 10);
            n /= 10;
            sum += negative && n == 0 ? -digit : digit;
        }
        return sum;
    }
}
