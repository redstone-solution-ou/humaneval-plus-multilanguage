static class Test
{
    public static void Check(int c, double[] numbers, long expected)
    {
        long result = Solution.SumSquares(numbers);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
