using System.Numerics;

static void Check(int c, BigInteger x, BigInteger shift, string expected)
{
    string result = Solution.CircularShift(x, shift);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        string shown = result is null ? "null" : $"\"{result}\"";
        throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
    }
}
