public static class Solution
{
    /// <summary>
    /// Parses a string of musical notes in a special ASCII format and returns the list
    /// of the number of beats that each note lasts. The notes are separated by spaces.
    /// </summary>
    /// <remarks>
    /// Here is a legend:
    /// <list type="bullet">
    /// <item><description><c>"o"</c> - whole note, lasts four beats</description></item>
    /// <item><description><c>"o|"</c> - half note, lasts two beats</description></item>
    /// <item><description><c>".|"</c> - quarter note, lasts one beat</description></item>
    /// </list>
    /// </remarks>
    /// <param name="musicString">The notes to parse.</param>
    /// <returns>The number of beats of each note, in order.</returns>
    /// <example>
    /// <code>
    /// Solution.ParseMusic("o o| .| o| o| .| .| .| .| o o")
    /// // returns [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
    /// </code>
    /// </example>
    public static List<long> ParseMusic(string musicString)
    {
        return musicString
            .Split(' ', StringSplitOptions.RemoveEmptyEntries)
            .Select(BeatsOf)
            .ToList();
    }

    private static long BeatsOf(string note) => note switch
    {
        "o" => 4L,
        "o|" => 2L,
        ".|" => 1L,
        _ => throw new ArgumentException($"Unknown note: {note}", nameof(note)),
    };
}
