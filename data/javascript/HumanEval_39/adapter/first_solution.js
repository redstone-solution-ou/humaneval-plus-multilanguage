const WITNESSES = [2n, 3n, 5n, 7n, 11n, 13n, 17n, 19n, 23n, 29n, 31n, 37n];

function modPow(base, exponent, modulus) {
  let result = 1n;
  let b = base % modulus;
  let e = exponent;
  while (e > 0n) {
    if (e & 1n) {
      result = (result * b) % modulus;
    }
    b = (b * b) % modulus;
    e >>= 1n;
  }
  return result;
}

// Miller-Rabin test, deterministic for all 64-bit values with these witnesses.
function isPrime(value) {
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
  while ((d & 1n) === 0n) {
    d >>= 1n;
    r += 1;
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
 * Returns the n-th number that is both a Fibonacci number and prime.
 *
 * The result is a BigInt, because the values quickly exceed
 * Number.MAX_SAFE_INTEGER.
 *
 * @param {number} n - 1-based position, a positive integer
 * @returns {bigint} the n-th prime Fibonacci number
 *
 * @example
 * primeFib(1); // 2n
 * primeFib(2); // 3n
 * primeFib(3); // 5n
 * primeFib(4); // 13n
 * primeFib(5); // 89n
 */
export function primeFib(n) {
  let current = 1n;
  let next = 2n;
  let found = 0;
  while (found < n) {
    [current, next] = [next, current + next];
    if (isPrime(current)) {
      found += 1;
    }
  }
  return current;
}
