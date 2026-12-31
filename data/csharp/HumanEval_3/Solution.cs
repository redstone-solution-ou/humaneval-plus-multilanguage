public static class Solution
{
    /// <summary>
    /// Given a list of deposit and withdrawal operations on a bank account that starts with
    /// a zero balance, detects whether the balance of the account falls below zero at any point.
    /// </summary>
    /// <param name="operations">
    /// The operations in order: a positive value is a deposit, a negative value is a withdrawal.
    /// </param>
    /// <returns>
    /// <c>true</c> if the balance is below zero after any of the operations; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.BelowZero([1, 2, 3])     // false
    /// Solution.BelowZero([1, 2, -4, 5]) // true
    /// </code>
    /// </example>
    public static bool BelowZero(IReadOnlyList<long> operations)
    {
        long balance = 0;
        foreach (long operation in operations)
        {
            balance += operation;
            if (balance < 0)
            {
                return true;
            }
        }

        return false;
    }
}
