static void Check(int c, long[] arr, bool expected)
{
    bool result = Solution.MoveOneBall(arr);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
