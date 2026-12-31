public static class Solution
{
    /// <summary>
    /// I think we all remember that feeling when the result of some long-awaited
    /// event is finally known. The feelings and thoughts you have at that moment are
    /// definitely worth noting down and comparing.
    /// Your task is to determine if a person correctly guessed the results of a number of matches.
    /// You are given two arrays of scores and guesses of equal length, where each index shows a match.
    /// Return an array of the same length denoting how far off each guess was. If they have guessed correctly,
    /// the value is 0, and if not, the value is the absolute difference between the guess and the score.
    /// </summary>
    /// <example>
    /// <code>
    /// Compare([1, 2, 3, 4, 5, 1], [1, 2, 3, 4, 2, -2]) // returns [0, 0, 0, 0, 3, 3]
    /// Compare([0, 5, 0, 0, 0, 4], [4, 1, 1, 0, 0, -2]) // returns [4, 4, 1, 0, 0, 6]
    /// </code>
    /// </example>
    /// <param name="game">The actual scores of the matches.</param>
    /// <param name="guess">The guessed scores, one for each match.</param>
    /// <returns>The absolute difference between the score and the guess of each match.</returns>
    public static long[] Compare(long[] game, long[] guess)
    {
        var result = new long[game.Length];
        for (int i = 0; i < game.Length; i++)
        {
            result[i] = Math.Abs(game[i] - guess[i]);
        }
        return result;
    }
}
