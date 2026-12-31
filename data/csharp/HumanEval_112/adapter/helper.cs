static class Test
{
    public static void Check(int c, string s, string chars, (string Result, bool IsPalindrome) expected)
    {
        var actual = Solution.ReverseDelete(s, chars);
        if (!string.Equals(actual.Result, expected.Result, StringComparison.Ordinal)
            || actual.IsPalindrome != expected.IsPalindrome)
        {
            throw new Exception(
                $"case {c}: got (\"{actual.Result}\", {actual.IsPalindrome}), expected (\"{expected.Result}\", {expected.IsPalindrome})");
        }
    }
}
