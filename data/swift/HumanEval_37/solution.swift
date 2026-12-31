/// Returns an array that is identical to `l` at the odd indices, while its values
/// at the even indices are the values at the even indices of `l`, sorted in
/// ascending order.
///
/// Indices are zero-based.
///
/// Examples:
/// ```swift
/// sortEven([1, 2, 3]) // [1, 2, 3]
/// sortEven([5, 6, 3, 4]) // [3, 6, 5, 4]
/// ```
func sortEven(_ l: [Double]) -> [Double] {
    let evenIndices = stride(from: 0, to: l.count, by: 2)
    let sortedValues = evenIndices.map { l[$0] }.sorted()
    var result = l
    for (index, value) in zip(evenIndices, sortedValues) {
        result[index] = value
    }
    return result
}
