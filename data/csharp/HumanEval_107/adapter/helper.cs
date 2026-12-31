public static class Test
{
    public static void Check(int c, long n, (long Even, long Odd) expected)
    {
        (long Even, long Odd) result = Solution.EvenOddPalindrome(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
