/** Returns the number of ways to choose 3 items out of `m`. */
function chooseThree(m: number): number {
  return m < 3 ? 0 : (m * (m - 1) * (m - 2)) / 6;
}

/**
 * Given a positive integer `n`, consider the integer array `a` of length `n`
 * whose elements, indexed from 1, are `a[i] = i * i - i + 1` (1 ≤ i ≤ n).
 *
 * Returns the number of triples `(a[i], a[j], a[k])` with `i < j < k` such that
 * `a[i] + a[j] + a[k]` is a multiple of 3.
 *
 * @example
 * getMaxTriples(5); // 1
 * // a = [1, 3, 7, 13, 21]
 * // The only valid triple is (1, 7, 13).
 *
 * @param n - The length of the array, a positive integer.
 * @returns The number of valid triples.
 */
export function getMaxTriples(n: number): number {
  // a[i] is 0 modulo 3 when i is 2 modulo 3, and 1 modulo 3 otherwise.
  // A sum of three such values is a multiple of 3 only if all residues match.
  const zeros = Math.floor((n + 1) / 3);
  const ones = n - zeros;
  return chooseThree(zeros) + chooseThree(ones);
}
