function isPrime(n: number): boolean {
  if (n < 2) {
    return false;
  }
  for (let divisor = 2; divisor * divisor <= n; divisor++) {
    if (n % divisor === 0) {
      return false;
    }
  }
  return true;
}

/**
 * Returns `x` if `n` is a prime number, and `y` otherwise.
 *
 * All the arguments are integers. Numbers less than 2 are not prime.
 *
 * @example
 * xOrY(7, 34, 12); // 34
 * xOrY(15, 8, 5); // 5
 */
export function xOrY(n: number, x: number, y: number): number {
  return isPrime(n) ? x : y;
}
