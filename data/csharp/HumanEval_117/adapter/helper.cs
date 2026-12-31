static string Show(List<string> words)
{
    return words is null ? "null" : "[" + string.Join(", ", words.Select(w => w is null ? "null" : "\"" + w + "\"")) + "]";
}

static void Check(int c, string s, long n, List<string> expected)
{
    List<string> result = Solution.SelectWords(s, n);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
