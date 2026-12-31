/// You're given a list of deposit and withdrawal operations on a bank account that starts with
/// zero balance. Your task is to detect if at any point the balance of the account falls below
/// zero, and at that point the function should return `true`. Otherwise it should return `false`.
///
/// # Examples
///
/// ```
/// assert_eq!(below_zero(&[1, 2, 3]), false);
/// assert_eq!(below_zero(&[1, 2, -4, 5]), true);
/// ```
pub fn below_zero(operations: &[i64]) -> bool {
    let mut balance: i64 = 0;
    for &operation in operations {
        balance += operation;
        if balance < 0 {
            return true;
        }
    }
    false
}
