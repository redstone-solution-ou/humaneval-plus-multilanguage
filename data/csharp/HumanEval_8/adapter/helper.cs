static void Check(int c, long[] numbers, (long Sum, long Product) expected)
{
    var result = Solution.SumProduct(numbers);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
