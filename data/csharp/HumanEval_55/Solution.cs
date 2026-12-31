public static class Solution
{
    /// <summary>
    /// Returns the <paramref name="n"/>-th Fibonacci number.
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.Fib(10) // 55
    /// Solution.Fib(1)  // 1
    /// Solution.Fib(8)  // 21
    /// </code>
    /// </example>
    public static long Fib(long n)
    {
        long current = 0;
        long next = 1;
        for (long i = 0; i < n; i++)
        {
            (current, next) = (next, current + next);
        }
        return current;
    }
}
