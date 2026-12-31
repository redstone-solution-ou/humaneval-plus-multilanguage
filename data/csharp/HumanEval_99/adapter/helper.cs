static void Check(int c, string value, System.Numerics.BigInteger expected)
{
    System.Numerics.BigInteger result = Solution.ClosestInteger(value);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
