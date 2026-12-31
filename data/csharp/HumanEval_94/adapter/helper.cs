static void Check(int c, long[] lst, long expected)
{
    long result = Solution.Skjkasdkd(lst);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
