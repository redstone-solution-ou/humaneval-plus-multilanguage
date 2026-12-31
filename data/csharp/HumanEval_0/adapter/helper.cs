static class Test
{
    public static void Check(int c, double[] numbers, double threshold, bool expected)
    {
        bool result = Solution.HasCloseElements(numbers, threshold);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
