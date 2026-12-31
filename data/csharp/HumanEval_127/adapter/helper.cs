static void Check(int c, (long Start, long End) interval1, (long Start, long End) interval2, string expected)
{
    string result = Solution.Intersection(interval1, interval2);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        string shown = result is null ? "null" : $"\"{result}\"";
        throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
    }
}
