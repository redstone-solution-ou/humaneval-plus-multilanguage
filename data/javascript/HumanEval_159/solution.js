/**
 * You're a hungry rabbit, and you have already eaten a certain number of carrots,
 * but now you need to eat more carrots to complete the day's meals.
 *
 * Return an array of
 * `[total number of carrots eaten after your meals, number of carrots left after your meals]`.
 * If there are not enough remaining carrots, you will eat all the remaining carrots,
 * but will still be hungry.
 *
 * Constraints:
 * - 0 <= number <= 1000
 * - 0 <= need <= 1000
 * - 0 <= remaining <= 1000
 *
 * Have fun :)
 *
 * @example
 * eat(5, 6, 10); // => [11, 4]
 * eat(4, 8, 9); // => [12, 1]
 * eat(1, 10, 10); // => [11, 0]
 * eat(2, 11, 5); // => [7, 0]
 *
 * @param {number} number - the integer number of carrots that you have already eaten
 * @param {number} need - the integer number of carrots that you need to eat
 * @param {number} remaining - the integer number of carrots that remain in stock
 * @returns {[number, number]} the total number of carrots eaten and the number of carrots left
 */
export function eat(number, need, remaining) {
  const eaten = Math.min(need, remaining);
  return [number + eaten, remaining - eaten];
}
