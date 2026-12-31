/// Returns the largest index of an element that is not greater than or equal to
/// the element immediately preceding it.
///
/// If no such element exists, returns `-1`. The given array does not contain
/// duplicate values.
///
/// Examples:
/// ```swift
/// canArrange([1, 2, 4, 3, 5]) // 3
/// canArrange([1, 2, 3]) // -1
/// ```
func canArrange(_ arr: [Double]) -> Int {
    for i in stride(from: arr.count - 1, to: 0, by: -1) where arr[i] < arr[i - 1] {
        return i
    }
    return -1
}
