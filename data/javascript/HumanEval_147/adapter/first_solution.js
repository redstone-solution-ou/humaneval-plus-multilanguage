/**
 * Number of ways to choose 3 items out of `count`.
 *
 * @param {number} count
 * @returns {number}
 */
function chooseThree(count) {
  return count < 3 ? 0 : (count * (count - 1) * (count - 2)) / 6;
}

/**
 * You are given a positive integer `n`. Consider the integer array `a` of
 * length `n` where, for each `i` (1 ≤ i ≤ n), the value of `a[i]` is
 * `i * i - i + 1` (the positions `i` are 1-based).
 *
 * Return the number of triples `(a[i], a[j], a[k])` of `a` where `i < j < k`
 * and `a[i] + a[j] + a[k]` is a multiple of 3.
 *
 * @example
 * getMaxTriples(5); // 1
 * // a = [1, 3, 7, 13, 21]
 * // The only valid triple is (1, 7, 13).
 *
 * @param {number} n - a positive integer, the length of the array
 * @returns {number} the number of valid triples
 */
export function getMaxTriples(n) {
  // a[i] is a multiple of 3 when i % 3 === 2, and otherwise a[i] % 3 === 1.
  // A sum of three such values is a multiple of 3 only if all three
  // remainders are equal.
  const zeros = Math.floor((n + 1) / 3);
  const ones = n - zeros;
  return chooseThree(zeros) + chooseThree(ones);
}
