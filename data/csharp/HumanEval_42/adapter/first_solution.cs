using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns a new list with each element of <paramref name="numbers"/> incremented by 1.
    /// </summary>
    /// <typeparam name="T">The numeric type of the elements, for example <c>long</c> or <c>double</c>.</typeparam>
    /// <param name="numbers">The numbers to increment.</param>
    /// <returns>A list of the incremented numbers, in the same order.</returns>
    /// <example>
    /// <code>
    /// IncrList(new List&lt;long&gt; { 1, 2, 3 })
    /// // => [2, 3, 4]
    /// IncrList(new List&lt;long&gt; { 5, 3, 5, 2, 3, 3, 9, 0, 123 })
    /// // => [6, 4, 6, 3, 4, 4, 10, 1, 124]
    /// </code>
    /// </example>
    public static List<T> IncrList<T>(List<T> numbers) where T : INumber<T>
    {
        return numbers.Select(x => x + T.One).ToList();
    }
}
