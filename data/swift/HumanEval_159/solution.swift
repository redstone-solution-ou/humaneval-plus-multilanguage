/// You're a hungry rabbit, and you have already eaten a certain number of carrots,
/// but now you need to eat more carrots to complete the day's meals.
///
/// Returns a tuple of the total number of carrots eaten after your meals and the
/// number of carrots left after your meals. If there are not enough remaining
/// carrots, you will eat all the remaining carrots, but will still be hungry.
///
/// Examples:
/// ```swift
/// eat(number: 5, need: 6, remaining: 10)   // (eaten: 11, left: 4)
/// eat(number: 4, need: 8, remaining: 9)    // (eaten: 12, left: 1)
/// eat(number: 1, need: 10, remaining: 10)  // (eaten: 11, left: 0)
/// eat(number: 2, need: 11, remaining: 5)   // (eaten: 7, left: 0)
/// ```
///
/// Constraints:
/// - `0 <= number <= 1000`
/// - `0 <= need <= 1000`
/// - `0 <= remaining <= 1000`
///
/// Have fun :)
///
/// - Parameters:
///   - number: The number of carrots that you have eaten.
///   - need: The number of carrots that you need to eat.
///   - remaining: The number of remaining carrots that exist in stock.
/// - Returns: The total number of carrots eaten, and the number of carrots left.
func eat(number: Int, need: Int, remaining: Int) -> (eaten: Int, left: Int) {
    let meal = min(need, remaining)
    return (eaten: number + meal, left: remaining - meal)
}
