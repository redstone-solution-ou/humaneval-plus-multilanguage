using System.Text;

public static class Solution
{
    /// <summary>
    /// Given a dictionary, returns <c>true</c> if all keys are strings in lower case
    /// or all keys are strings in upper case; otherwise returns <c>false</c>.
    /// Returns <c>false</c> if the given dictionary is empty.
    /// </summary>
    /// <remarks>
    /// A string is in lower (upper) case if it contains at least one letter and all of its
    /// letters are lower (upper) case. Other characters, such as digits, spaces and
    /// underscores, are ignored.
    /// </remarks>
    /// <param name="dictionary">The dictionary whose keys are checked. A key may be of any type.</param>
    /// <returns>Whether the keys are all lower-case strings or all upper-case strings.</returns>
    /// <example>
    /// <code>
    /// CheckDictCase(new() { ["a"] = "apple", ["b"] = "banana" })                      // true
    /// CheckDictCase(new() { ["a"] = "apple", ["A"] = "banana", ["B"] = "banana" })    // false
    /// CheckDictCase(new() { ["a"] = "apple", [8] = "banana" })                        // false
    /// CheckDictCase(new() { ["Name"] = "John", ["Age"] = "36", ["City"] = "Houston" }) // false
    /// CheckDictCase(new() { ["STATE"] = "NC", ["ZIP"] = "12345" })                    // true
    /// </code>
    /// </example>
    public static bool CheckDictCase(Dictionary<object, object> dictionary)
    {
        if (dictionary.Count == 0)
        {
            return false;
        }

        return dictionary.Keys.All(key => key is string s && IsLowerCase(s))
            || dictionary.Keys.All(key => key is string s && IsUpperCase(s));
    }

    private static bool IsLowerCase(string text)
    {
        bool hasLower = false;
        foreach (Rune rune in text.EnumerateRunes())
        {
            if (Rune.IsUpper(rune) || IsTitleCase(rune))
            {
                return false;
            }
            hasLower |= Rune.IsLower(rune);
        }
        return hasLower;
    }

    private static bool IsUpperCase(string text)
    {
        bool hasUpper = false;
        foreach (Rune rune in text.EnumerateRunes())
        {
            if (Rune.IsLower(rune) || IsTitleCase(rune))
            {
                return false;
            }
            hasUpper |= Rune.IsUpper(rune);
        }
        return hasUpper;
    }

    private static bool IsTitleCase(Rune rune) =>
        Rune.GetUnicodeCategory(rune) == System.Globalization.UnicodeCategory.TitlecaseLetter;
}
