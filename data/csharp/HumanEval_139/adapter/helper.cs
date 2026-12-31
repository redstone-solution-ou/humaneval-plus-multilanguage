using System.Numerics;

static class Test
{
    public static void Check(int c, long n, BigInteger expected)
    {
        BigInteger result = Solution.SpecialFactorial(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
