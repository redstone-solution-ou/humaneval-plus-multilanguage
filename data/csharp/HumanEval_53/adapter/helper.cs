using System.Numerics;

static void Check(int c, BigInteger x, BigInteger y, BigInteger expected)
{
    BigInteger result = Solution.Add(x, y);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
