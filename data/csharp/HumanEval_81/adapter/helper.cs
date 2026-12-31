static string Show(List<string> values)
{
    return values == null
        ? "null"
        : "[" + string.Join(", ", values.Select(v => v == null ? "null" : "\"" + v + "\"")) + "]";
}

static void Check(int c, List<double> grades, List<string> expected)
{
    List<string> result = Solution.NumericalLetterGrade(grades);
    if (result == null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
