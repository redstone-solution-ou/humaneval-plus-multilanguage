/**
 * Returns all the prime numbers that are strictly less than `n`, in ascending order.
 *
 * @param n - A non-negative integer.
 * @returns The array of the primes less than `n`.
 *
 * @example
 * countUpTo(5);  // [2, 3]
 * countUpTo(11); // [2, 3, 5, 7]
 * countUpTo(0);  // []
 * countUpTo(20); // [2, 3, 5, 7, 11, 13, 17, 19]
 * countUpTo(1);  // []
 * countUpTo(18); // [2, 3, 5, 7, 11, 13, 17]
 */
export function countUpTo(n: number): number[] {
  const primes: number[] = [];
  for (let candidate = 2; candidate < n; candidate++) {
    if (isPrime(candidate)) {
      primes.push(candidate);
    }
  }
  return primes;
}

function isPrime(value: number): boolean {
  if (value < 2) {
    return false;
  }
  for (let divisor = 2; divisor * divisor <= value; divisor++) {
    if (value % divisor === 0) {
      return false;
    }
  }
  return true;
}
