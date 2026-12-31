using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Computes the <paramref name="n"/>-th element of the FibFib number sequence.
    /// The FibFib sequence is similar to the Fibonacci sequence and is defined as follows:
    /// <code>
    /// FibFib(0) == 0
    /// FibFib(1) == 0
    /// FibFib(2) == 1
    /// FibFib(n) == FibFib(n - 1) + FibFib(n - 2) + FibFib(n - 3)
    /// </code>
    /// The computation should be efficient. The result can exceed the range of <see cref="long"/>.
    /// </summary>
    /// <param name="n">The zero-based, non-negative index of the element.</param>
    /// <returns>The <paramref name="n"/>-th element of the sequence.</returns>
    /// <example>
    /// <code>
    /// FibFib(1) // returns 0
    /// FibFib(5) // returns 4
    /// FibFib(8) // returns 24
    /// </code>
    /// </example>
    public static BigInteger FibFib(long n)
    {
        BigInteger a = BigInteger.Zero;
        BigInteger b = BigInteger.Zero;
        BigInteger c = BigInteger.One;

        for (long i = 0; i < n; i++)
        {
            (a, b, c) = (b, c, a + b + c);
        }

        return a;
    }
}
