using System.Numerics;

public static class Test
{
    public static void Check(int c, BigInteger n, List<BigInteger> expected)
    {
        List<BigInteger> result = Solution.GetOddCollatz(n);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }

    private static string Show(List<BigInteger> values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }
}
