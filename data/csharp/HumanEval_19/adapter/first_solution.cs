public static class Solution
{
    private static readonly string[] Numerals =
    {
        "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine"
    };

    /// <summary>
    /// Sorts a space-delimited string of numerals from "zero" to "nine".
    /// Valid choices are "zero", "one", "two", "three", "four", "five", "six", "seven", "eight" and "nine".
    /// </summary>
    /// <param name="numbers">The space-delimited numerals.</param>
    /// <returns>The string with the numbers sorted from smallest to largest.</returns>
    /// <example>
    /// <code>
    /// Solution.SortNumbers("three one five") // "one three five"
    /// </code>
    /// </example>
    public static string SortNumbers(string numbers)
    {
        var sorted = numbers
            .Split(' ', StringSplitOptions.RemoveEmptyEntries)
            .OrderBy(word => Array.IndexOf(Numerals, word));
        return string.Join(" ", sorted);
    }
}
