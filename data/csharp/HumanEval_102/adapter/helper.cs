public static class Test
{
    public static void Check(int c, long x, long y, long expected)
    {
        long result = Solution.ChooseNum(x, y);
        if (result != expected)
        {
            throw new Exception($"case {c}: ChooseNum({x}, {y}) returned {result}, expected {expected}");
        }
    }
}
