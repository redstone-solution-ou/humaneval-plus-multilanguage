/// Sorts an array of integers in ascending order of the number of ones in
/// their binary representation. Integers with the same number of ones are
/// sorted by their decimal value, in ascending order.
///
/// For a negative integer, count the ones in the binary representation of its
/// absolute value (for example, -5 has two ones, like 5). Ties are still
/// sorted by the signed value.
///
/// Examples:
///
///     sortArray([1, 5, 2, 3, 4]) // [1, 2, 4, 3, 5]
///     sortArray([-2, -3, -4, -5, -6]) // [-4, -2, -6, -5, -3]
///     sortArray([1, 0, 2, 3, 4]) // [0, 1, 2, 4, 3]
///
/// - Parameter arr: The integers to sort.
/// - Returns: A new array with the sorted integers.
func sortArray(_ arr: [Int]) -> [Int] {
    return arr.sorted { a, b in
        let onesA = a.magnitude.nonzeroBitCount
        let onesB = b.magnitude.nonzeroBitCount
        return onesA == onesB ? a < b : onesA < onesB
    }
}
