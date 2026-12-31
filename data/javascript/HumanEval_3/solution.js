/**
 * Given a list of deposit and withdrawal operations on a bank account that
 * starts with a balance of zero, detects whether the balance of the account
 * falls below zero at any point.
 *
 * @param {number[]} operations - Integer amounts, in order: positive for a
 *   deposit, negative for a withdrawal.
 * @returns {boolean} `true` if the balance is below zero after any operation,
 *   `false` otherwise.
 *
 * @example
 * belowZero([1, 2, 3]); // false
 *
 * @example
 * belowZero([1, 2, -4, 5]); // true
 */
export function belowZero(operations) {
  let balance = 0;
  for (const amount of operations) {
    balance += amount;
    if (balance < 0) {
      return true;
    }
  }
  return false;
}
