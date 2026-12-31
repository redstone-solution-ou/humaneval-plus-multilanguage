/**
 * Detects whether a bank account balance ever falls below zero.
 *
 * The account starts with a balance of zero, and `operations` lists the
 * deposits (positive) and withdrawals (negative) in the order in which they
 * are applied.
 *
 * @param operations - The deposit and withdrawal amounts, as integers.
 * @returns `true` if the balance is below zero at any point, otherwise `false`.
 *
 * @example
 * belowZero([1, 2, 3]); // false
 * belowZero([1, 2, -4, 5]); // true
 */
export function belowZero(operations: readonly number[]): boolean {
  let balance = 0;
  for (const operation of operations) {
    balance += operation;
    if (balance < 0) {
      return true;
    }
  }
  return false;
}
