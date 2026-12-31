using System.Numerics;

static void Check(int c, BigInteger a, bool expected)
{
    bool result = Solution.IsCube(a);
    if (result != expected)
    {
        throw new Exception($"case {c}: IsCube({a}) returned {result}, expected {expected}");
    }
}
