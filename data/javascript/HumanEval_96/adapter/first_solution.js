/**
 * Returns all the prime numbers that are strictly less than `n`, in ascending
 * order.
 *
 * @param {number} n - A non-negative integer.
 * @returns {number[]} The prime numbers less than `n`.
 *
 * @example
 * countUpTo(5); // => [2, 3]
 * countUpTo(11); // => [2, 3, 5, 7]
 * countUpTo(0); // => []
 * countUpTo(20); // => [2, 3, 5, 7, 11, 13, 17, 19]
 * countUpTo(1); // => []
 * countUpTo(18); // => [2, 3, 5, 7, 11, 13, 17]
 */
export function countUpTo(n) {
  const primes = [];
  const composite = new Uint8Array(n);
  for (let i = 2; i < n; i++) {
    if (composite[i]) continue;
    primes.push(i);
    for (let j = i * i; j < n; j += i) {
      composite[j] = 1;
    }
  }
  return primes;
}
