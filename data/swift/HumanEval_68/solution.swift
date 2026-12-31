/// Plucks one node from a branch of a tree and returns it.
///
/// The branch is given as an array of non-negative integer nodes. The plucked
/// node is the node with the smallest even value. If several nodes have the
/// same smallest even value, the one with the smallest index is plucked.
///
/// Example 1:
///
///     pluck([4, 2, 3])  // [2, 1]
///
/// 2 is the smallest even value, and its smallest index is 1.
///
/// Example 2:
///
///     pluck([1, 2, 3])  // [2, 1]
///
/// 2 is the smallest even value, and its smallest index is 1.
///
/// Example 3:
///
///     pluck([])  // []
///
/// Example 4:
///
///     pluck([5, 0, 3, 0, 4, 2])  // [0, 1]
///
/// 0 is the smallest even value. There are two zeros, so the first zero, which
/// has the smallest index, is chosen.
///
/// - Parameter nodes: The values of the nodes. It has at most 10000 elements,
///   and each value is greater than or equal to 0. It may be empty.
/// - Returns: The array `[smallestValue, index]` of the plucked node, where
///   `index` is zero-based, or an empty array if `nodes` is empty or has no
///   even values.
func pluck(_ nodes: [Int]) -> [Int] {
    var best: (value: Int, index: Int)?
    for (index, value) in nodes.enumerated() where value.isMultiple(of: 2) {
        if let current = best, current.value <= value {
            continue
        }
        best = (value, index)
    }
    guard let best else { return [] }
    return [best.value, best.index]
}
