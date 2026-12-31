/**
 * You're a hungry rabbit, and you have already eaten a certain number of carrots,
 * but now you need to eat more carrots to complete the day's meals.
 *
 * Return a tuple of the total number of carrots eaten after your meals and
 * the number of carrots left after your meals. If there are not enough
 * remaining carrots, you will eat all the remaining carrots, but will still be hungry.
 *
 * Constraints:
 * - 0 <= eaten <= 1000
 * - 0 <= need <= 1000
 * - 0 <= remaining <= 1000
 *
 * Have fun :)
 *
 * @example
 * eat(5, 6, 10); // [11, 4]
 * eat(4, 8, 9); // [12, 1]
 * eat(1, 10, 10); // [11, 0]
 * eat(2, 11, 5); // [7, 0]
 *
 * @param eaten - The number of carrots that you have already eaten (an integer).
 * @param need - The number of carrots that you still need to eat (an integer).
 * @param remaining - The number of carrots that remain in stock (an integer).
 * @returns The pair `[total eaten, carrots left]`.
 */
export function eat(eaten: number, need: number, remaining: number): [number, number] {
  const meal = Math.min(need, remaining);
  return [eaten + meal, remaining - meal];
}
