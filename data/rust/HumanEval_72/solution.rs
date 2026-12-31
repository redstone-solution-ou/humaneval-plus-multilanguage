/// Returns `true` if the object `q` will fly, and `false` otherwise.
///
/// The object `q` will fly if it is balanced (it is a palindromic list) and the sum of its
/// elements is less than or equal to the maximum possible weight `w`.
///
/// # Examples
///
/// ```
/// // 1 + 2 is less than the maximum possible weight, but it's unbalanced.
/// assert_eq!(will_it_fly(&[1, 2], 5), false);
///
/// // It's balanced, but 3 + 2 + 3 is more than the maximum possible weight.
/// assert_eq!(will_it_fly(&[3, 2, 3], 1), false);
///
/// // 3 + 2 + 3 is less than the maximum possible weight, and it's balanced.
/// assert_eq!(will_it_fly(&[3, 2, 3], 9), true);
///
/// // 3 is less than the maximum possible weight, and it's balanced.
/// assert_eq!(will_it_fly(&[3], 5), true);
/// ```
pub fn will_it_fly(q: &[i64], w: i64) -> bool {
    q.iter().sum::<i64>() <= w && q.iter().eq(q.iter().rev())
}
