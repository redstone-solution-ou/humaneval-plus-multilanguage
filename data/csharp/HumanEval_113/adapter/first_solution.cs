public static class Solution
{
    /// <summary>
    /// Given a list of strings, where each string consists of only digits, returns a list of strings.
    /// Each element i of the output should be
    /// "the number of odd elements in the string i of the input."
    /// where every letter 'i' is replaced by the number of odd digits in the i-th string of the input.
    /// </summary>
    /// <example>
    /// <code>
    /// OddCount(["1234567"])
    /// // => ["the number of odd elements 4n the str4ng 4 of the 4nput."]
    /// OddCount(["3", "11111111"])
    /// // => ["the number of odd elements 1n the str1ng 1 of the 1nput.",
    /// //     "the number of odd elements 8n the str8ng 8 of the 8nput."]
    /// </code>
    /// </example>
    public static List<string> OddCount(List<string> lst)
    {
        var result = new List<string>(lst.Count);
        foreach (string s in lst)
        {
            int n = s.Count(ch => ch is '1' or '3' or '5' or '7' or '9');
            result.Add($"the number of odd elements {n}n the str{n}ng {n} of the {n}nput.");
        }
        return result;
    }
}
