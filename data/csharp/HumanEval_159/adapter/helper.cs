static void Check(int c, long number, long need, long remaining, long[] expected)
{
    long[] result = Solution.Eat(number, need, remaining);
    if (result is null || !result.SequenceEqual(expected))
    {
        string shown = result is null ? "null" : "[" + string.Join(", ", result) + "]";
        throw new Exception($"case {c}: got {shown}, expected [{string.Join(", ", expected)}]");
    }
}
