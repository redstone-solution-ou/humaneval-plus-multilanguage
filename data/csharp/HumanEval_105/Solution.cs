public static class Solution
{
    private static readonly string[] DigitNames =
        ["One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"];

    /// <summary>
    /// Given an array of integers, sorts the integers that are between 1 and 9 inclusive,
    /// reverses the resulting array, and then replaces each digit by its corresponding name from
    /// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
    /// </summary>
    /// <param name="arr">The integers to process. Any number outside the range 1 to 9 is ignored.</param>
    /// <returns>The names of the digits, from the largest digit to the smallest.</returns>
    /// <example>
    /// <code>
    /// ByLength([2, 1, 1, 4, 5, 8, 2, 3])
    ///     // sort    -> [1, 1, 2, 2, 3, 4, 5, 8]
    ///     // reverse -> [8, 5, 4, 3, 2, 2, 1, 1]
    ///     // returns ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
    ///
    /// // If the array is empty, return an empty array:
    /// ByLength([])            // returns []
    ///
    /// // If the array has any strange number, ignore it:
    /// ByLength([1, -1, 55])   // returns ["One"]
    /// </code>
    /// </example>
    public static string[] ByLength(long[] arr)
    {
        return arr
            .Where(n => n is >= 1 and <= 9)
            .OrderByDescending(n => n)
            .Select(n => DigitNames[(int)(n - 1)])
            .ToArray();
    }
}
