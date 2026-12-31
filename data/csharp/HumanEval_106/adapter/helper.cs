using System.Numerics;

static string Show(List<BigInteger> values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}

static void Check(int c, long n, List<BigInteger> expected)
{
    List<BigInteger> result = Solution.F(n);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
