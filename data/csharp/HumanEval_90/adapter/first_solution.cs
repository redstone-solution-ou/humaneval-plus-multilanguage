public static class Solution
{
    /// <summary>
    /// You are given a list of integers.
    /// Returns the 2nd smallest element of the list,
    /// or <c>null</c> if there is no such element.
    /// </summary>
    /// <example>
    /// <code>
    /// NextSmallest([1, 2, 3, 4, 5]) == 2
    /// NextSmallest([5, 1, 4, 3, 2]) == 2
    /// NextSmallest([]) == null
    /// NextSmallest([1, 1]) == null
    /// </code>
    /// </example>
    public static long? NextSmallest(List<long> numbers)
    {
        long? smallest = null;
        long? second = null;

        foreach (long number in numbers)
        {
            if (smallest is null || number < smallest)
            {
                second = smallest;
                smallest = number;
            }
            else if (number > smallest && (second is null || number < second))
            {
                second = number;
            }
        }

        return second;
    }
}
