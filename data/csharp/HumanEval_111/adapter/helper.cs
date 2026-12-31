public static class Test
{
    public static void Check(int c, string test, Dictionary<string, long> expected)
    {
        Dictionary<string, long> result = Solution.Histogram(test);
        if (!Same(result, expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }

    private static bool Same(Dictionary<string, long> result, Dictionary<string, long> expected)
    {
        if (result is null || result.Count != expected.Count)
        {
            return false;
        }
        foreach (KeyValuePair<string, long> entry in expected)
        {
            if (!result.TryGetValue(entry.Key, out long value) || value != entry.Value)
            {
                return false;
            }
        }
        return true;
    }

    private static string Show(Dictionary<string, long> d)
    {
        if (d is null)
        {
            return "null";
        }
        return "{" + string.Join(", ", d.Select(e => "[\"" + e.Key + "\"] = " + e.Value)) + "}";
    }
}
