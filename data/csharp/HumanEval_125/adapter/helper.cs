static void Check(int c, string txt, string[] expected)
{
    SplitResult result = Solution.SplitWords(txt);
    if (result is not SplitResult.Words words
        || words.Items is null
        || !words.Items.SequenceEqual(expected, StringComparer.Ordinal))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {ShowWords(expected)}");
    }
}

static void Check(int c, string txt, long expected)
{
    SplitResult result = Solution.SplitWords(txt);
    if (result is not SplitResult.LetterCount count || count.Value != expected)
    {
        throw new Exception($"case {c}: got {Show(result)}, expected LetterCount {expected}");
    }
}

static string Show(SplitResult result) => result switch
{
    SplitResult.Words words => ShowWords(words.Items),
    SplitResult.LetterCount count => $"LetterCount {count.Value}",
    _ => "null",
};

static string ShowWords(IEnumerable<string> items) =>
    items is null ? "Words null" : "Words [" + string.Join(", ", items.Select(s => "\"" + s + "\"")) + "]";
