static class Test
{
    public static void Check(int c, long a, bool expected)
    {
        bool result = Solution.IsMultiplyPrime(a);
        if (result != expected)
        {
            throw new Exception($"case {c}: IsMultiplyPrime({a}) returned {result}, expected {expected}");
        }
    }
}
