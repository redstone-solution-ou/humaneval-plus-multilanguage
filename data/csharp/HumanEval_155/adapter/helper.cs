using System.Numerics;

static void Check(int c, BigInteger num, (long Even, long Odd) expected)
{
    var result = Solution.EvenOddCount(num);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
