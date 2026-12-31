/// You are given two-dimensional data as a slice of rows. It is similar to a
/// matrix, but unlike in a matrix, each row may contain a different number of
/// columns.
///
/// Given `lst` and an integer `x`, find every occurrence of `x` in the data and
/// return a vector of coordinates, `[(r1, c1), (r2, c2), ...]`, where each tuple
/// is `(row, column)`, with both indices starting at 0.
///
/// Sort the coordinates by row in ascending order. Within the same row, sort
/// them by column in descending order.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     get_row(
///         &[
///             vec![1, 2, 3, 4, 5, 6],
///             vec![1, 2, 3, 4, 1, 6],
///             vec![1, 2, 3, 4, 5, 1],
///         ],
///         1,
///     ),
///     vec![(0, 0), (1, 4), (1, 0), (2, 5), (2, 0)]
/// );
/// assert_eq!(get_row(&[], 1), vec![]);
/// assert_eq!(get_row(&[vec![], vec![1], vec![1, 2, 3]], 3), vec![(2, 2)]);
/// ```
pub fn get_row(lst: &[Vec<i64>], x: i64) -> Vec<(usize, usize)> {
    let mut coordinates = Vec::new();
    for (r, row) in lst.iter().enumerate() {
        for (c, &value) in row.iter().enumerate().rev() {
            if value == x {
                coordinates.push((r, c));
            }
        }
    }
    coordinates
}
