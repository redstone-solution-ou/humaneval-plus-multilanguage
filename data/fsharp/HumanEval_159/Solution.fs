module Solution

/// You're a hungry rabbit, and you have already eaten a certain number of carrots,
/// but now you need to eat more carrots to complete the day's meals.
/// Return a tuple of (total number of eaten carrots after your meals,
/// number of carrots left after your meals).
/// If there are not enough remaining carrots, you will eat all remaining carrots,
/// but will still be hungry.
///
/// Parameters:
///   number: the number of carrots that you have eaten.
///   need: the number of carrots that you need to eat.
///   remaining: the number of remaining carrots that exist in stock.
///
/// Constraints:
///   number, need and remaining are each between 0 and 1000, inclusive.
///
/// Examples:
///   eat 5L 6L 10L = (11L, 4L)
///   eat 4L 8L 9L = (12L, 1L)
///   eat 1L 10L 10L = (11L, 0L)
///   eat 2L 11L 5L = (7L, 0L)
///
/// Have fun :)
let eat (number: int64) (need: int64) (remaining: int64) : int64 * int64 =
    let eaten = min need remaining
    (number + eaten, remaining - eaten)
