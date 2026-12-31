/**
 * Given a positive integer `n`, returns a tuple with the number of even and odd
 * integer palindromes that fall within the range from 1 to `n`, inclusive.
 *
 * Example 1:
 *
 *     evenOddPalindrome(3) // => [1, 2]
 *
 * Explanation: the integer palindromes are 1, 2, 3. One of them is even, and
 * two of them are odd.
 *
 * Example 2:
 *
 *     evenOddPalindrome(12) // => [4, 6]
 *
 * Explanation: the integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four
 * of them are even, and 6 of them are odd.
 *
 * Notes:
 * 1. 1 <= n <= 10^3
 * 2. The returned tuple has the number of even and odd integer palindromes,
 *    respectively.
 */
export function evenOddPalindrome(n: number): [number, number] {
  let even = 0;
  let odd = 0;
  for (let i = 1; i <= n; i++) {
    if (!isPalindrome(i)) {
      continue;
    }
    if (i % 2 === 0) {
      even++;
    } else {
      odd++;
    }
  }
  return [even, odd];
}

function isPalindrome(value: number): boolean {
  const digits = String(value);
  return digits === [...digits].reverse().join("");
}
