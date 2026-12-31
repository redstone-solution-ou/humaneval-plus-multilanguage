public static class Solution
{
    /// <summary>
    /// From a list of integers, removes all elements that occur more than once.
    /// Keeps the order of the elements left the same as in the input.
    /// </summary>
    /// <example>
    /// <code>
    /// RemoveDuplicates([1, 2, 3, 2, 4]) // returns [1, 3, 4]
    /// </code>
    /// </example>
    public static List<long> RemoveDuplicates(List<long> numbers)
    {
        var counts = new Dictionary<long, int>();
        foreach (long number in numbers)
        {
            counts[number] = counts.GetValueOrDefault(number) + 1;
        }

        return numbers.Where(number => counts[number] == 1).ToList();
    }
}
