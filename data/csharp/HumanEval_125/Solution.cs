/// <summary>The result of <see cref="Solution.SplitWords"/>: either a list of words or a letter count.</summary>
public abstract record SplitResult
{
    private SplitResult() { }

    /// <summary>The words that the text was split into.</summary>
    public sealed record Words(IReadOnlyList<string> Items) : SplitResult;

    /// <summary>The number of lower-case letters with an odd position in the alphabet.</summary>
    public sealed record LetterCount(long Value) : SplitResult;
}

public static class Solution
{
    /// <summary>
    /// Given a string of words, returns the words split on whitespace, as a <see cref="SplitResult.Words"/>.
    /// If the text contains no whitespace, splits on commas ',' instead.
    /// If the text contains no commas either, returns a <see cref="SplitResult.LetterCount"/> with the number
    /// of lower-case letters that have an odd position in the alphabet, where 'a' is 0, 'b' is 1, ... 'z' is 25.
    /// </summary>
    /// <example>
    /// <code>
    /// SplitWords("Hello world!") // Words with the items ["Hello", "world!"]
    /// SplitWords("Hello,world!") // Words with the items ["Hello", "world!"]
    /// SplitWords("abcdef")       // LetterCount with the value 3
    /// </code>
    /// </example>
    public static SplitResult SplitWords(string txt)
    {
        if (txt.Any(char.IsWhiteSpace))
        {
            // A null separator array splits on all whitespace characters.
            return new SplitResult.Words(txt.Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries));
        }

        if (txt.Contains(','))
        {
            // Empty pieces are left out, as in the whitespace split.
            return new SplitResult.Words(txt.Split(',', StringSplitOptions.RemoveEmptyEntries));
        }

        return new SplitResult.LetterCount(txt.LongCount(IsOddLowerCaseLetter));
    }

    private static bool IsOddLowerCaseLetter(char ch) =>
        ch >= 'a' && ch <= 'z' && (ch - 'a') % 2 == 1;
}
