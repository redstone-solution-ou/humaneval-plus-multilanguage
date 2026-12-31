using System.Numerics;

static void Check(int c, BigInteger n, BigInteger expected)
{
    BigInteger result = Solution.Digits(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
