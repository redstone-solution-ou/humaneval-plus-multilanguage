/// You're a hungry rabbit, and you have already eaten a certain number of carrots,
/// but now you need to eat more carrots to complete the day's meals.
///
/// Returns a tuple `(total, left)`, where `total` is the total number of carrots
/// eaten after your meals, and `left` is the number of carrots left after your meals.
///
/// If there are not enough remaining carrots, you will eat all the remaining
/// carrots, but will still be hungry.
///
/// # Arguments
///
/// * `number` - the number of carrots that you have already eaten.
/// * `need` - the number of carrots that you still need to eat.
/// * `remaining` - the number of remaining carrots that exist in stock.
///
/// # Constraints
///
/// * `0 <= number <= 1000`
/// * `0 <= need <= 1000`
/// * `0 <= remaining <= 1000`
///
/// # Examples
///
/// ```
/// assert_eq!(eat(5, 6, 10), (11, 4));
/// assert_eq!(eat(4, 8, 9), (12, 1));
/// assert_eq!(eat(1, 10, 10), (11, 0));
/// assert_eq!(eat(2, 11, 5), (7, 0));
/// ```
///
/// Have fun :)
pub fn eat(number: i64, need: i64, remaining: i64) -> (i64, i64) {
    let eaten = need.min(remaining);
    (number + eaten, remaining - eaten)
}
