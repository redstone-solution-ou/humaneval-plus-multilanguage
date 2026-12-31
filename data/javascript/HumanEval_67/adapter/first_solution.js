/**
 * Counts the mangoes in a basket that contains only apples, oranges and mangoes.
 *
 * The string `s` gives the number of apples and the number of oranges in the
 * basket, in the form "5 apples and 6 oranges". The integer `n` is the total
 * number of fruits in the basket.
 *
 * @example
 * fruitDistribution("5 apples and 6 oranges", 19); // 19 - 5 - 6 = 8
 * fruitDistribution("0 apples and 1 oranges", 3); // 3 - 0 - 1 = 2
 * fruitDistribution("2 apples and 3 oranges", 100); // 100 - 2 - 3 = 95
 * fruitDistribution("100 apples and 1 oranges", 120); // 120 - 100 - 1 = 19
 *
 * @param {string} s - The description of the numbers of apples and oranges.
 * @param {number} n - The total number of fruits in the basket.
 * @returns {number} The number of mangoes in the basket.
 */
export function fruitDistribution(s, n) {
  const counts = s.match(/\d+/g) ?? [];
  return counts.reduce((rest, count) => rest - Number(count), n);
}
