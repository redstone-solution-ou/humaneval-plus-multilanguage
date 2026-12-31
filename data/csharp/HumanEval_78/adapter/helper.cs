static void Check(int c, string num, long expected)
{
    long result = Solution.HexKey(num);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
