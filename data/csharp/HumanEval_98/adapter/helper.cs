public static partial class Test
{
    static void Check(int c, string s, long expected)
    {
        long result = Solution.CountUpper(s);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
