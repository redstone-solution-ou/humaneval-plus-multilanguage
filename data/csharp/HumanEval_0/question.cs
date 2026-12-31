public static class Solution
{
    /// <summary>
    /// Checks whether any two numbers in the given list are closer to each other than
    /// the given threshold.
    /// </summary>
    /// <param name="numbers">The numbers to compare.</param>
    /// <param name="threshold">The distance that two numbers must be strictly below to count as close.</param>
    /// <returns>
    /// <c>true</c> if two elements at different positions are closer than
    /// <paramref name="threshold"/>; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.HasCloseElements([1.0, 2.0, 3.0], 0.5); // false
    /// Solution.HasCloseElements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3); // true
    /// </code>
    /// </example>
    public static bool HasCloseElements(IReadOnlyList<double> numbers, double threshold)
    {
        throw new NotImplementedException();
    }
}
