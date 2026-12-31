public static class Test
{
    public static void Check(int c, List<long> lst1, List<long> lst2, string expected)
    {
        string result = Solution.Exchange(lst1, lst2);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
