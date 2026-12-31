/**
 * Computes the average of the integers from n through m (including n and m),
 * rounds it to the nearest integer, and converts that to binary.
 * An average exactly halfway between two integers is rounded to the even one.
 * If n is greater than m, returns -1.
 *
 * @example
 * roundedAvg(1, 5);   // => "0b11"
 * roundedAvg(7, 5);   // => -1
 * roundedAvg(10, 20); // => "0b1111"
 * roundedAvg(20, 33); // => "0b11010"
 *
 * @param {number} n - a positive integer
 * @param {number} m - a positive integer
 * @returns {string | number} the binary string with the prefix "0b", or the number -1
 */
export function roundedAvg(n, m) {
  if (n > m) {
    return -1;
  }
  // The average of consecutive integers is the midpoint of the two ends.
  const sum = n + m;
  let average = Math.floor(sum / 2);
  // An odd sum means a fraction of exactly one half: round to the even integer.
  if (sum % 2 === 1 && average % 2 === 1) {
    average += 1;
  }
  return `0b${average.toString(2)}`;
}
