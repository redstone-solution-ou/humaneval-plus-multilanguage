/// Given a slice of integers, returns a vector with the same integers in strange order.
///
/// Strange sorting is when you start with the minimum value,
/// then the maximum of the remaining integers, then the minimum, and so on.
///
/// # Examples
///
/// ```
/// assert_eq!(strange_sort_list(&[1, 2, 3, 4]), vec![1, 4, 2, 3]);
/// assert_eq!(strange_sort_list(&[5, 5, 5, 5]), vec![5, 5, 5, 5]);
/// assert_eq!(strange_sort_list(&[]), vec![]);
/// ```
pub fn strange_sort_list(lst: &[i64]) -> Vec<i64> {
    let mut sorted = lst.to_vec();
    sorted.sort_unstable();

    let mut remaining = sorted.into_iter();
    let mut result = Vec::with_capacity(lst.len());
    while let Some(min) = remaining.next() {
        result.push(min);
        if let Some(max) = remaining.next_back() {
            result.push(max);
        }
    }
    result
}
