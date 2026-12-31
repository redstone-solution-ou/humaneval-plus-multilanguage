public static class Solution
{
    /// <summary>
    /// For a given list of input numbers, calculates the Mean Absolute Deviation
    /// around the mean of this dataset.
    /// Mean Absolute Deviation is the average absolute difference between each
    /// element and a centerpoint (the mean in this case):
    /// MAD = average | x - x_mean |
    /// </summary>
    /// <param name="numbers">The input numbers; the list is not empty.</param>
    /// <returns>The Mean Absolute Deviation of the numbers.</returns>
    /// <example>
    /// <code>
    /// Solution.MeanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0]) // returns 1.0
    /// </code>
    /// </example>
    public static double MeanAbsoluteDeviation(IReadOnlyList<double> numbers)
    {
        double mean = numbers.Average();
        return numbers.Average(x => Math.Abs(x - mean));
    }
}
