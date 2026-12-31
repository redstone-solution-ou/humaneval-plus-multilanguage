public static class Solution
{
    /// <summary>
    /// From a supplied array of numbers (of length at least two), selects the two that are
    /// the closest to each other and returns them in order (smaller number, larger number).
    /// </summary>
    /// <param name="numbers">The numbers to search; contains at least two elements.</param>
    /// <returns>The two closest numbers, the smaller one first.</returns>
    /// <example>
    /// <code>
    /// FindClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]) // returns (2.0, 2.2)
    /// FindClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]) // returns (2.0, 2.0)
    /// </code>
    /// </example>
    public static (double Smaller, double Larger) FindClosestElements(double[] numbers)
    {
        // Sort a copy, so that the caller's array is unchanged.
        // The closest pair is then a pair of neighbors.
        double[] sorted = [.. numbers];
        Array.Sort(sorted);

        var closest = (Smaller: sorted[0], Larger: sorted[1]);
        for (int i = 2; i < sorted.Length; i++)
        {
            if (sorted[i] - sorted[i - 1] < closest.Larger - closest.Smaller)
            {
                closest = (sorted[i - 1], sorted[i]);
            }
        }

        return closest;
    }
}
