using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Computes the <paramref name="n"/>-th element of the Fib4 number sequence.
    /// </summary>
    /// <remarks>
    /// The Fib4 number sequence is similar to the Fibonacci sequence and is defined as follows:
    /// <code>
    /// Fib4(0) -> 0
    /// Fib4(1) -> 0
    /// Fib4(2) -> 2
    /// Fib4(3) -> 0
    /// Fib4(n) -> Fib4(n - 1) + Fib4(n - 2) + Fib4(n - 3) + Fib4(n - 4)
    /// </code>
    /// Compute the element efficiently. Do not use recursion.
    /// </remarks>
    /// <param name="n">The zero-based, non-negative index of the element.</param>
    /// <returns>The <paramref name="n"/>-th element of the sequence, which can exceed the range of a 64-bit integer.</returns>
    /// <example>
    /// <code>
    /// Solution.Fib4(5) // 4
    /// Solution.Fib4(6) // 8
    /// Solution.Fib4(7) // 14
    /// </code>
    /// </example>
    public static BigInteger Fib4(long n)
    {
        BigInteger a = 0, b = 0, c = 2, d = 0;
        for (long i = 0; i < n; i++)
        {
            (a, b, c, d) = (b, c, d, a + b + c + d);
        }
        return a;
    }
}
