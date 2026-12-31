static class Test
{
    public static void Check(int c, Dictionary<object, object> dictionary, bool expected)
    {
        bool result = Solution.CheckDictCase(dictionary);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
