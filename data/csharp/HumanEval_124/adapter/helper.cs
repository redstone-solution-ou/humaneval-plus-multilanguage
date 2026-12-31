public static partial class Test
{
    static void Check(int c, string date, bool expected)
    {
        bool result = Solution.ValidDate(date);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
