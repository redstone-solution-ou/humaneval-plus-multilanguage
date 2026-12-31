public static partial class Test
{
    static void Check(int c, string x, string n, bool expected)
    {
        bool result = Solution.Simplify(x, n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
