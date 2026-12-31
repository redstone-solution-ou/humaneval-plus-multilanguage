/// You're given a list of deposit and withdrawal operations on a bank account that starts with
/// zero balance. Your task is to detect if at any point the balance of the account falls below zero,
/// and at that point the function should return `true`. Otherwise it should return `false`.
///
/// ```swift
/// belowZero([1, 2, 3])      // false
/// belowZero([1, 2, -4, 5])  // true
/// ```
func belowZero(_ operations: [Int]) -> Bool {
    var balance = 0
    for operation in operations {
        balance += operation
        if balance < 0 {
            return true
        }
    }
    return false
}
