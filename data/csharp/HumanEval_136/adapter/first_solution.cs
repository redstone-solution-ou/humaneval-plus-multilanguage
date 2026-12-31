public static class Solution
{
    /// <summary>
    /// Finds the largest of the negative integers and the smallest of the positive integers in a list.
    /// </summary>
    /// <param name="numbers">The integers to search.</param>
    /// <returns>
    /// A tuple whose first item is the largest negative integer, or <c>null</c> if the list has no
    /// negative integers, and whose second item is the smallest positive integer, or <c>null</c> if
    /// the list has no positive integers.
    /// </returns>
    /// <example>
    /// <code>
    /// LargestSmallestIntegers([2, 4, 1, 3, 5, 7]) // (null, 1)
    /// LargestSmallestIntegers([])                 // (null, null)
    /// LargestSmallestIntegers([0])                // (null, null)
    /// </code>
    /// </example>
    public static (long? LargestNegative, long? SmallestPositive) LargestSmallestIntegers(IReadOnlyList<long> numbers)
    {
        long? largestNegative = null;
        long? smallestPositive = null;

        foreach (long number in numbers)
        {
            if (number < 0 && (largestNegative is null || number > largestNegative))
            {
                largestNegative = number;
            }
            else if (number > 0 && (smallestPositive is null || number < smallestPositive))
            {
                smallestPositive = number;
            }
        }

        return (largestNegative, smallestPositive);
    }
}
