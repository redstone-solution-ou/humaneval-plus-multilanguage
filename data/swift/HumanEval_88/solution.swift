/// Returns a sorted copy of an array of non-negative integers.
///
/// The order depends on the sum of the first and the last element of `array`:
/// - if the sum is odd, the result is sorted in ascending order;
/// - if the sum is even, the result is sorted in descending order.
///
/// The given array is not changed. An empty array gives an empty array.
///
/// Examples:
/// ```swift
/// sortArray([])                     // []
/// sortArray([5])                    // [5]
/// sortArray([2, 4, 3, 0, 1, 5])     // [0, 1, 2, 3, 4, 5]
/// sortArray([2, 4, 3, 0, 1, 5, 6])  // [6, 5, 4, 3, 2, 1, 0]
/// ```
///
/// - Parameter array: The non-negative integers to sort. They can be as large as `Int.max`.
/// - Returns: A new array with the same elements in the required order.
func sortArray(_ array: [Int]) -> [Int] {
    guard let first = array.first, let last = array.last else {
        return []
    }
    // The sum is odd exactly when the parities differ; this avoids overflow.
    let sumIsOdd = first.isMultiple(of: 2) != last.isMultiple(of: 2)
    return sumIsOdd ? array.sorted() : array.sorted(by: >)
}
