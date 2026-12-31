static void Check(int c, long[] arr, long? expected)
{
    long? result = Solution.ProdSigns(arr);
    if (result != expected)
    {
        string got = result?.ToString() ?? "null";
        string want = expected?.ToString() ?? "null";
        throw new Exception($"case {c}: got {got}, expected {want}");
    }
}
