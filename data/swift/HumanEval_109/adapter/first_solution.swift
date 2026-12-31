/// Determines whether an array can be sorted using only right shifts.
///
/// We have an array `arr` of N integers in random order. Your task is to
/// determine if it is possible to get an array sorted in non-decreasing order
/// by performing the following operation on the given array:
/// you are allowed to perform the right shift operation any number of times.
///
/// One right shift operation means shifting all elements of the array by one
/// position in the right direction. The last element of the array is moved to
/// the starting position in the array, i.e. index 0.
///
/// If the given array is empty, return `true`.
///
/// Examples:
///
/// ```swift
/// moveOneBall([3, 4, 5, 1, 2]) // true
/// ```
/// Explanation: By performing 2 right shift operations, non-decreasing order
/// can be achieved for the given array.
///
/// ```swift
/// moveOneBall([3, 5, 4, 1, 2]) // false
/// ```
/// Explanation: It is not possible to get non-decreasing order for the given
/// array by performing any number of right shift operations.
///
/// - Parameter arr: The array of integers. It is guaranteed to have unique elements.
/// - Returns: `true` if the sorted array can be obtained by performing the
///   operation above, `false` otherwise.
func moveOneBall(_ arr: [Int]) -> Bool {
    // A rotation of a sorted array has at most one descent when read cyclically.
    var descents = 0
    for i in arr.indices where arr[i] > arr[(i + 1) % arr.count] {
        descents += 1
    }
    return descents <= 1
}
