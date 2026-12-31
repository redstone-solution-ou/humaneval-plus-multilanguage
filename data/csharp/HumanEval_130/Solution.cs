public static class Solution
{
    /// <summary>
    /// Everyone knows the Fibonacci sequence: it was studied deeply by mathematicians
    /// in the last couple of centuries. However, what people don't know is the
    /// Tribonacci sequence. It is defined by the recurrence:
    /// <code>
    /// Tri(1) = 3
    /// Tri(n) = 1 + n / 2, if n is even.
    /// Tri(n) = Tri(n - 1) + Tri(n - 2) + Tri(n + 1), if n is odd.
    /// </code>
    /// For example:
    /// <code>
    /// Tri(2) = 1 + (2 / 2) = 2
    /// Tri(4) = 3
    /// Tri(3) = Tri(2) + Tri(1) + Tri(4)
    ///        = 2 + 3 + 3 = 8
    /// </code>
    /// Given a non-negative integer <paramref name="n"/>, return a list of the
    /// first n + 1 numbers of the Tribonacci sequence, starting with the number at index 0.
    /// </summary>
    /// <param name="n">The non-negative index of the last number to return.</param>
    /// <returns>The numbers of the sequence at the indices 0 to n, in order.</returns>
    /// <example>
    /// <code>
    /// Solution.Tri(3) // returns [1, 3, 2, 8]
    /// </code>
    /// </example>
    public static List<double> Tri(long n)
    {
        var sequence = new List<double>();
        for (int i = 0; i <= n; i++)
        {
            if (i == 1)
            {
                sequence.Add(3);
            }
            else if (i % 2 == 0)
            {
                sequence.Add(EvenTerm(i));
            }
            else
            {
                sequence.Add(sequence[i - 1] + sequence[i - 2] + EvenTerm(i + 1));
            }
        }
        return sequence;
    }

    private static double EvenTerm(int i) => 1 + i / 2;
}
