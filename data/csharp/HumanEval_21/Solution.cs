public static class Solution
{
    /// <summary>
    /// Given a list of numbers (of at least two elements), applies a linear transform to that list,
    /// such that the smallest number becomes 0 and the largest becomes 1.
    /// </summary>
    /// <example>
    /// <code>
    /// RescaleToUnit([1.0, 2.0, 3.0, 4.0, 5.0]) // returns [0.0, 0.25, 0.5, 0.75, 1.0]
    /// </code>
    /// </example>
    public static List<double> RescaleToUnit(List<double> numbers)
    {
        double min = numbers.Min();
        double max = numbers.Max();
        return numbers.Select(x => (x - min) / (max - min)).ToList();
    }
}
