public static class Solution
{
    /// <summary>
    /// Receives a hexadecimal number as a string and counts the number of hexadecimal
    /// digits that are primes (a prime number, or a prime, is a natural number
    /// greater than 1 that is not a product of two smaller natural numbers).
    /// </summary>
    /// <remarks>
    /// Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
    /// Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
    /// So you have to count the occurrences of the following digits: 2, 3, 5, 7,
    /// B (= decimal 11), D (= decimal 13).
    /// Note: you may assume the input is always a correct hexadecimal number or an empty string,
    /// and the symbols A, B, C, D, E, F are always uppercase.
    /// </remarks>
    /// <param name="num">The hexadecimal number, or an empty string.</param>
    /// <returns>The number of digits of <paramref name="num"/> that are primes.</returns>
    /// <example>
    /// <code>
    /// Solution.HexKey("AB")               // returns 1
    /// Solution.HexKey("1077E")            // returns 2
    /// Solution.HexKey("ABED1A33")         // returns 4
    /// Solution.HexKey("123456789ABCDEF0") // returns 6
    /// Solution.HexKey("2020")             // returns 2
    /// </code>
    /// </example>
    public static long HexKey(string num)
    {
        const string primeDigits = "2357BD";
        return num.LongCount(digit => primeDigits.Contains(digit));
    }
}
