/// Given an array of integers, sorts the integers that are between 1 and 9 inclusive,
/// reverses the resulting array, and then replaces each digit by its corresponding name from
/// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
///
/// For example:
/// ```swift
/// let arr = [2, 1, 1, 4, 5, 8, 2, 3]
/// // -> sort arr -> [1, 1, 2, 2, 3, 4, 5, 8]
/// // -> reverse arr -> [8, 5, 4, 3, 2, 2, 1, 1]
/// byLength(arr) // ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
/// ```
///
/// If the array is empty, returns an empty array:
/// ```swift
/// byLength([]) // []
/// ```
///
/// If the array has any strange number, ignores it:
/// ```swift
/// let arr = [1, -1, 55]
/// // -> sort arr -> [-1, 1, 55]
/// // -> reverse arr -> [55, 1, -1]
/// byLength(arr) // ["One"]
/// ```
func byLength(_ arr: [Int]) -> [String] {
    let names = ["One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"]
    return arr
        .filter { (1...9).contains($0) }
        .sorted(by: >)
        .map { names[$0 - 1] }
}
