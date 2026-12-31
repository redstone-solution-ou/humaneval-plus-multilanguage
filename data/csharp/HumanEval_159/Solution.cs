public static class Solution
{
    /// <summary>
    /// You're a hungry rabbit, and you have already eaten a certain number of carrots,
    /// but now you need to eat more carrots to complete the day's meals.
    /// If there are not enough remaining carrots, you will eat all the remaining carrots,
    /// but you will still be hungry.
    /// </summary>
    /// <param name="number">The number of carrots that you have already eaten (from 0 to 1000).</param>
    /// <param name="need">The number of carrots that you need to eat (from 0 to 1000).</param>
    /// <param name="remaining">The number of remaining carrots that exist in stock (from 0 to 1000).</param>
    /// <returns>
    /// An array of two items: the total number of carrots eaten after your meals,
    /// then the number of carrots left after your meals.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.Eat(5, 6, 10)  // returns [11, 4]
    /// Solution.Eat(4, 8, 9)   // returns [12, 1]
    /// Solution.Eat(1, 10, 10) // returns [11, 0]
    /// Solution.Eat(2, 11, 5)  // returns [7, 0]
    /// </code>
    /// </example>
    public static long[] Eat(long number, long need, long remaining)
    {
        long eaten = Math.Min(need, remaining);
        return [number + eaten, remaining - eaten];
    }
}
