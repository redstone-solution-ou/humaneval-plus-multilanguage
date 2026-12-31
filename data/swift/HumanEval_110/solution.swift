/// Determines whether it is possible to exchange elements between two arrays
/// of numbers so that `lst1` contains only even numbers.
///
/// There is no limit on the number of elements exchanged between `lst1` and `lst2`.
///
/// For example:
///
///     exchange([1, 2, 3, 4], [1, 2, 3, 4]) // "YES"
///     exchange([1, 2, 3, 4], [1, 5, 3, 4]) // "NO"
///
/// - Parameters:
///   - lst1: The array that must end up with only even numbers. It is assumed to be non-empty.
///   - lst2: The array to exchange elements with. It is assumed to be non-empty.
/// - Returns: `"YES"` if it is possible to exchange elements between `lst1` and `lst2`
///   to make all the elements of `lst1` even, otherwise `"NO"`.
func exchange(_ lst1: [Int], _ lst2: [Int]) -> String {
    let oddCount = lst1.filter { !$0.isMultiple(of: 2) }.count
    let evenCount = lst2.filter { $0.isMultiple(of: 2) }.count
    return evenCount >= oddCount ? "YES" : "NO"
}
