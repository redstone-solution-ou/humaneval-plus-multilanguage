static void Check(int c, string text, long expected)
{
    long result = Solution.CountDistinctCharacters(text);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
