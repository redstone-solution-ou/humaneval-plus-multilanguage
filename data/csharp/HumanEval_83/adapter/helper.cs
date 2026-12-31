using System.Numerics;

static void Check(int c, long n, BigInteger expected)
{
    BigInteger result = Solution.StartsOneEnds(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
