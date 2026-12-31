using System.Text;

public static class Solution
{
    /// <summary>
    /// Checks whether two words have the same characters, regardless of
    /// how many times each character occurs and in which order.
    /// </summary>
    /// <example>
    /// <code>
    /// SameChars("eabcdzzzz", "dddzzzzzzzddeddabc") // => true
    /// SameChars("abcd", "dddddddabc")              // => true
    /// SameChars("dddddddabc", "abcd")              // => true
    /// SameChars("eabcd", "dddddddabc")             // => false
    /// SameChars("abcd", "dddddddabce")             // => false
    /// SameChars("eabcdzzzz", "dddzzzzzzzddddabc")  // => false
    /// </code>
    /// </example>
    public static bool SameChars(string s0, string s1)
    {
        var chars = new HashSet<Rune>();
        foreach (Rune rune in s0.EnumerateRunes())
        {
            chars.Add(rune);
        }

        var others = new HashSet<Rune>();
        foreach (Rune rune in s1.EnumerateRunes())
        {
            others.Add(rune);
        }

        return chars.SetEquals(others);
    }
}
