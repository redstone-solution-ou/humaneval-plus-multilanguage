static string Show(string[] values)
{
    return values is null
        ? "null"
        : "[" + string.Join(", ", values.Select(v => v is null ? "null" : "\"" + v + "\"")) + "]";
}

static void Check(int c, string planet1, string planet2, string[] expected)
{
    string[] result = Solution.Bf(planet1, planet2);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
