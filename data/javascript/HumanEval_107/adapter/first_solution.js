/**
 * Given a positive integer n, return a pair `[even, odd]` with the number of
 * even and odd integer palindromes that fall within the range 1 to n, inclusive.
 *
 * Example 1:
 *
 *   evenOddPalindrome(3) // => [1, 2]
 *
 *   The integer palindromes are 1, 2, 3. One of them is even, and two of them
 *   are odd.
 *
 * Example 2:
 *
 *   evenOddPalindrome(12) // => [4, 6]
 *
 *   The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
 *   even, and six of them are odd.
 *
 * Notes:
 *   1. 1 <= n <= 10^3
 *   2. The returned array has the number of even and odd integer palindromes,
 *      in that order.
 *
 * @param {number} n - a positive integer
 * @returns {[number, number]} the counts of even and odd palindromes
 */
export function evenOddPalindrome(n) {
  let even = 0;
  let odd = 0;
  for (let i = 1; i <= n; i++) {
    if (!isPalindrome(i)) continue;
    if (i % 2 === 0) {
      even++;
    } else {
      odd++;
    }
  }
  return [even, odd];
}

function isPalindrome(value) {
  const digits = String(value);
  return digits === [...digits].reverse().join("");
}
