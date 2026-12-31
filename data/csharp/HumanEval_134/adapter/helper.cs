static void Check(int c, string text, bool expected)
{
    bool result = Solution.CheckIfLastCharIsALetter(text);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
