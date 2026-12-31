using System.Numerics;

static void Check(int c, BigInteger[] arr, long expected)
{
    long result = Solution.CountNums(arr);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
