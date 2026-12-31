public static class Solution
{
    /// <summary>
    /// Filters a list of arbitrary values, keeping only the integers, in their original order.
    /// </summary>
    /// <remarks>
    /// Integers are boxed as <see cref="long"/>. Values of any other type (for example
    /// <see cref="double"/>, <see cref="bool"/>, <see cref="string"/>, <c>null</c>, lists and
    /// dictionaries) are dropped. Integers inside nested collections are not extracted.
    /// </remarks>
    /// <example>
    /// <code><![CDATA[
    /// FilterIntegers(["a", 3.14, 5L])
    /// // => [5]
    /// FilterIntegers([1L, 2L, 3L, "abc", new Dictionary<object, object?>(), new List<object?>()])
    /// // => [1, 2, 3]
    /// ]]></code>
    /// </example>
    public static List<long> FilterIntegers(List<object?> values)
    {
        return values.OfType<long>().ToList();
    }
}
