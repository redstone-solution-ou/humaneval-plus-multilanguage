/// Determines whether `arr` can be sorted in non-decreasing order using only
/// right shift operations.
///
/// The slice holds `N` integers in random order. You are allowed to perform the
/// right shift operation any number of times (including zero).
///
/// One right shift operation means shifting all elements of the array by one
/// position to the right. The last element of the array is moved to the
/// starting position, i.e. index 0.
///
/// Returns `true` if the sorted array can be obtained by performing the above
/// operation, and `false` otherwise. If the given slice is empty, returns `true`.
///
/// Note: the given slice is guaranteed to have unique elements.
///
/// # Examples
///
/// ```
/// // By performing 2 right shift operations, non-decreasing order can be
/// // achieved for the given array.
/// assert_eq!(move_one_ball(&[3, 4, 5, 1, 2]), true);
///
/// // It is not possible to get non-decreasing order for the given array by
/// // performing any number of right shift operations.
/// assert_eq!(move_one_ball(&[3, 5, 4, 1, 2]), false);
/// ```
pub fn move_one_ball(arr: &[i64]) -> bool {
    // A rotation of a sorted array has at most one descent when the array is
    // read as a circle.
    let descents = arr
        .iter()
        .zip(arr.iter().cycle().skip(1))
        .filter(|(current, next)| current > next)
        .count();
    descents <= 1
}
