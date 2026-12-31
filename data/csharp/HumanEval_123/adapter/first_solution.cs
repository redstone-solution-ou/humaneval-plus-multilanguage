using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Given a positive integer <paramref name="n"/>, returns a sorted list of the odd numbers
    /// in its Collatz sequence.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined
    /// as follows: start with any positive integer n. Then each term is obtained from the
    /// previous term as follows: if the previous term is even, the next term is one half of
    /// the previous term. If the previous term is odd, the next term is 3 times the previous
    /// term plus 1. The conjecture is that no matter what value of n, the sequence will always
    /// reach 1.
    /// </para>
    /// <para>
    /// Notes:
    /// 1. The Collatz sequence for 1 is [1].
    /// 2. The returned list is sorted in increasing order.
    /// </para>
    /// </remarks>
    /// <param name="n">The positive integer that starts the sequence.</param>
    /// <returns>The odd numbers of the sequence, in increasing order.</returns>
    /// <example>
    /// <code>
    /// GetOddCollatz(5) // returns [1, 5]
    /// // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers are only 1 and 5.
    /// </code>
    /// </example>
    public static List<BigInteger> GetOddCollatz(BigInteger n)
    {
        var odds = new List<BigInteger> { BigInteger.One };
        while (n > BigInteger.One)
        {
            if (n.IsEven)
            {
                n /= 2;
            }
            else
            {
                odds.Add(n);
                n = 3 * n + 1;
            }
        }

        odds.Sort();
        return odds;
    }
}
