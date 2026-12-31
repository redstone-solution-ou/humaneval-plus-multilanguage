static void Check(int c, double[] arr, long expected)
{
    long result = Solution.CanArrange(arr);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
