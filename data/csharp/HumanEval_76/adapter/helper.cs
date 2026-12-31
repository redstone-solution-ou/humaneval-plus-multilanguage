using System.Numerics;

static void Check(int c, BigInteger x, BigInteger n, bool expected)
{
    bool result = Solution.IsSimplePower(x, n);
    if (result != expected)
    {
        throw new Exception($"case {c}: IsSimplePower({x}, {n}) returned {result}, expected {expected}");
    }
}
