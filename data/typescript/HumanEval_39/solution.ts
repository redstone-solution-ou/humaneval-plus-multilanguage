const WITNESSES: readonly bigint[] = [
  2n, 3n, 5n, 7n, 11n, 13n, 17n, 19n, 23n, 29n, 31n, 37n, 41n,
];

function modPow(base: bigint, exponent: bigint, modulus: bigint): bigint {
  let result = 1n;
  let b = base % modulus;
  let e = exponent;
  while (e > 0n) {
    if (e % 2n === 1n) {
      result = (result * b) % modulus;
    }
    b = (b * b) % modulus;
    e /= 2n;
  }
  return result;
}

/** Miller-Rabin test; with these witnesses it is exact for values below 3.3e24. */
function isPrime(value: bigint): boolean {
  if (value < 2n) {
    return false;
  }
  for (const p of WITNESSES) {
    if (value % p === 0n) {
      return value === p;
    }
  }

  let d = value - 1n;
  let r = 0;
  while (d % 2n === 0n) {
    d /= 2n;
    r++;
  }

  for (const a of WITNESSES) {
    let x = modPow(a, d, value);
    if (x === 1n || x === value - 1n) {
      continue;
    }
    let composite = true;
    for (let i = 1; i < r; i++) {
      x = (x * x) % value;
      if (x === value - 1n) {
        composite = false;
        break;
      }
    }
    if (composite) {
      return false;
    }
  }
  return true;
}

/**
 * Returns the `n`-th number (1-based) that is both a Fibonacci number and prime.
 *
 * The result is a `bigint`, because these numbers quickly exceed
 * `Number.MAX_SAFE_INTEGER`.
 *
 * @example
 * primeFib(1); // 2n
 * primeFib(2); // 3n
 * primeFib(3); // 5n
 * primeFib(4); // 13n
 * primeFib(5); // 89n
 */
export function primeFib(n: number): bigint {
  let current = 1n;
  let next = 2n;
  let found = 0;
  while (true) {
    if (isPrime(current)) {
      found++;
      if (found >= n) {
        return current;
      }
    }
    [current, next] = [next, current + next];
  }
}
