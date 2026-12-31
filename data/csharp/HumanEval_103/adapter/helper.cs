public static class Test
{
    public static void Check(int c, long n, long m, object expected)
    {
        object result = Solution.RoundedAvg(n, m);

        // A boxed int holds the same integer value as a boxed long.
        object actual = result is int i ? (long)i : result;

        if (!Equals(actual, expected))
        {
            throw new Exception($"case {c}: RoundedAvg({n}, {m}) returned {Show(actual)}, expected {Show(expected)}");
        }
    }

    private static string Show(object value)
    {
        if (value is null)
        {
            return "null";
        }

        return value is string s ? "\"" + s + "\"" : $"{value} ({value.GetType().Name})";
    }
}
