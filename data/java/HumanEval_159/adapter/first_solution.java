public class Solution {

    /**
     * You're a hungry rabbit, and you already have eaten a certain number of carrots,
     * but now you need to eat more carrots to complete the day's meals.
     *
     * <p>If there are not enough remaining carrots, you will eat all remaining carrots,
     * but will still be hungry.
     *
     * <p>Examples:
     * <pre>{@code
     * eat(5, 6, 10)  -> [11, 4]
     * eat(4, 8, 9)   -> [12, 1]
     * eat(1, 10, 10) -> [11, 0]
     * eat(2, 11, 5)  -> [7, 0]
     * }</pre>
     *
     * <p>Constraints:
     * <ul>
     *   <li>0 <= number <= 1000</li>
     *   <li>0 <= need <= 1000</li>
     *   <li>0 <= remaining <= 1000</li>
     * </ul>
     *
     * <p>Have fun :)
     *
     * @param number the number of carrots that you have eaten
     * @param need the number of carrots that you need to eat
     * @param remaining the number of remaining carrots that exist in stock
     * @return an array of two elements: the total number of eaten carrots after your meals,
     *     and the number of carrots left after your meals
     */
    public static long[] eat(long number, long need, long remaining) {
        long eaten = Math.min(need, remaining);
        return new long[] {number + eaten, remaining - eaten};
    }
}
