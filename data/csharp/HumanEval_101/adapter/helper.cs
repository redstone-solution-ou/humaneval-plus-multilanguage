static string Show(string[] words)
{
    return words is null ? "null" : "[" + string.Join(", ", words.Select(w => w is null ? "null" : "\"" + w + "\"")) + "]";
}

static void Check(int c, string s, string[] expected)
{
    string[] result = Solution.WordsString(s);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result!)}, expected {Show(expected)}");
    }
}
