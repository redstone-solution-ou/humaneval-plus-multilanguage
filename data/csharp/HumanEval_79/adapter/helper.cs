static void Check(int c, System.Numerics.BigInteger number, string expected)
{
    string result = Solution.DecimalToBinary(number);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        string shown = result is null ? "null" : $"\"{result}\"";
        throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
    }
}
