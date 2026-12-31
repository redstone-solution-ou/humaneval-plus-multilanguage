using System.Numerics;

static void Check(int c, long[] numbers, BigInteger expected)
{
    BigInteger result = Solution.SumSquares(numbers);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
