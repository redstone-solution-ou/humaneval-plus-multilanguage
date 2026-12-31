static void Check(int c, object a, object b, object? expected)
{
    object? result = Solution.CompareOne(a, b);
    if (!Same(result, expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static bool Same(object? result, object? expected)
{
    if (Equals(result, expected))
    {
        return true;
    }
    return result is double r && expected is double e
        && Math.Abs(r - e) <= 1e-06 + 1e-7 * Math.Abs(e);
}

static string Show(object? value) => value switch
{
    null => "null",
    string s => $"\"{s}\" (string)",
    _ => FormattableString.Invariant($"{value} ({value.GetType().Name})"),
};
