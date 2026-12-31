/// Given a non-empty slice of integers, returns the sum of all of the odd
/// elements that are in even positions (positions are 0-based indices).
///
/// # Examples
///
/// ```
/// assert_eq!(solution(&[5, 8, 7, 1]), 12);
/// assert_eq!(solution(&[3, 3, 3, 3, 3]), 9);
/// assert_eq!(solution(&[30, 13, 24, 321]), 0);
/// ```
pub fn solution(lst: &[i64]) -> i64 {
    lst.iter().step_by(2).filter(|&&x| x % 2 != 0).sum()
}
