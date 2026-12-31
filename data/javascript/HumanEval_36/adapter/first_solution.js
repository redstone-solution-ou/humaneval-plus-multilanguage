/**
 * Returns the number of times the digit 7 appears in the integers less than n
 * that are divisible by 11 or 13.
 *
 * @param {number} n
 * @returns {number}
 *
 * @example
 * fizzBuzz(50); // 0
 *
 * @example
 * fizzBuzz(78); // 2
 *
 * @example
 * fizzBuzz(79); // 3
 */
export function fizzBuzz(n) {
  let count = 0;
  for (let i = 0; i < n; i++) {
    if (i % 11 === 0 || i % 13 === 0) {
      count += countSevens(i);
    }
  }
  return count;
}

function countSevens(value) {
  let count = 0;
  for (let rest = value; rest > 0; rest = Math.floor(rest / 10)) {
    if (rest % 10 === 7) {
      count++;
    }
  }
  return count;
}
