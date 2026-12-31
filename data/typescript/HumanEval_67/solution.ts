/**
 * Returns the number of mango fruits in a basket that contains apples, oranges
 * and mangoes.
 *
 * @param s - A string that gives the number of apples and oranges in the
 *   basket, for example `"5 apples and 6 oranges"`.
 * @param n - The total number of fruits in the basket.
 * @returns The number of mangoes in the basket.
 *
 * @example
 * fruitDistribution("5 apples and 6 oranges", 19); // 19 - 5 - 6 = 8
 * fruitDistribution("0 apples and 1 oranges", 3); // 3 - 0 - 1 = 2
 * fruitDistribution("2 apples and 3 oranges", 100); // 100 - 2 - 3 = 95
 * fruitDistribution("100 apples and 1 oranges", 120); // 120 - 100 - 1 = 19
 */
export function fruitDistribution(s: string, n: number): number {
  const counts = s.match(/\d+/g) ?? [];
  return counts.reduce((rest, count) => rest - Number(count), n);
}
