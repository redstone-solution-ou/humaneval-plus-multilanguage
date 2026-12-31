/**
 * Given a list of deposit and withdrawal operations on a bank account that starts with a
 * zero balance, detects whether the balance of the account falls below zero at any point.
 *
 * Positive values are deposits and negative values are withdrawals.
 *
 * Examples:
 * ```
 * belowZero(listOf(1L, 2L, 3L)) // false
 * belowZero(listOf(1L, 2L, -4L, 5L)) // true
 * ```
 *
 * @param operations the operations, in the order in which they are applied
 * @return `true` if the balance is below zero after any operation, `false` otherwise
 */
fun belowZero(operations: List<Long>): Boolean {
    var balance = 0L
    for (operation in operations) {
        balance += operation
        if (balance < 0L) return true
    }
    return false
}
