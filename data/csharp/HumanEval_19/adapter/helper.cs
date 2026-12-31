public static partial class Test
{
    static void Check(int c, string numbers, string expected)
    {
        string result = Solution.SortNumbers(numbers);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
