static class Test
{
    public static void Check(int c, long[][] grid, long capacity, long expected)
    {
        long result = Solution.MaxFill(grid, capacity);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
