/// Returns the median of the elements in the list `l`.
///
/// The list is not necessarily sorted, and it contains at least one element.
/// When the number of elements is even, the median is the mean of the two
/// middle elements in sorted order.
///
/// Examples:
/// ```swift
/// median([3, 1, 2, 4, 5]) // 3.0
/// median([-10, 4, 6, 1000, 10, 20]) // 8.0
/// ```
func median(_ l: [Double]) -> Double {
    precondition(!l.isEmpty, "the median of an empty list is undefined")
    let sorted = l.sorted()
    let middle = sorted.count / 2
    if sorted.count.isMultiple(of: 2) {
        return (sorted[middle - 1] + sorted[middle]) / 2
    }
    return sorted[middle]
}
