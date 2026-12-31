static void Check(int c, string a, string b, bool expected)
{
    bool result = Solution.CycPatternCheck(a, b);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
