public static class Solution
{
    /// <summary>
    /// Returns a tuple with the sum and the product of all the integers in a list.
    /// The empty sum is 0 and the empty product is 1.
    /// </summary>
    /// <param name="numbers">The integers to add and to multiply.</param>
    /// <returns>The sum and the product of <paramref name="numbers"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.SumProduct([])           // (0, 1)
    /// Solution.SumProduct([1, 2, 3, 4]) // (10, 24)
    /// </code>
    /// </example>
    public static (long Sum, long Product) SumProduct(IReadOnlyList<long> numbers)
    {
        long sum = 0;
        long product = 1;
        foreach (long number in numbers)
        {
            sum += number;
            product *= number;
        }
        return (sum, product);
    }
}
