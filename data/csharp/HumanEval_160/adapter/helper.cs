using System.Numerics;

public static class Test
{
    public static void Check(int c, string[] operators, long[] operands, BigInteger expected)
    {
        BigInteger result = Solution.DoAlgebra(operators, operands);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
