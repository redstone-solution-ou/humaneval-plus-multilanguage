public static class Solution
{
    /// <summary>
    /// Given a list of positive integers, returns a sorted list of all the elements
    /// that do not contain any even digit.
    /// </summary>
    /// <remarks>
    /// The returned list is sorted in increasing order.
    /// </remarks>
    /// <param name="numbers">The list of positive integers.</param>
    /// <returns>The elements without any even digit, in increasing order.</returns>
    /// <example>
    /// <code>
    /// Solution.UniqueDigits([15, 33, 1422, 1])    // returns [1, 15, 33]
    /// Solution.UniqueDigits([152, 323, 1422, 10]) // returns []
    /// </code>
    /// </example>
    public static List<long> UniqueDigits(List<long> numbers)
    {
        return numbers.Where(HasOnlyOddDigits).OrderBy(n => n).ToList();
    }

    private static bool HasOnlyOddDigits(long number)
    {
        do
        {
            if (number % 2 == 0)
            {
                return false;
            }
            number /= 10;
        } while (number != 0);

        return true;
    }
}
