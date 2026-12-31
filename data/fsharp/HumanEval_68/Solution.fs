module Solution

/// Given a list representing a branch of a tree that has non-negative integer nodes,
/// pluck one of the nodes and return it.
///
/// The plucked node is the node with the smallest even value.
/// If several nodes have the same smallest even value, pluck the one with the smallest index.
///
/// The plucked node is returned as a list of two items, [smallestValue; index],
/// where the index is zero-based.
/// If there are no even values or the given list is empty, return [].
///
/// Example 1:
///     pluck [4L; 2L; 3L] = [2L; 1L]
///     Explanation: 2 is the smallest even value, and its index is 1.
///
/// Example 2:
///     pluck [1L; 2L; 3L] = [2L; 1L]
///     Explanation: 2 is the smallest even value, and its index is 1.
///
/// Example 3:
///     pluck [] = []
///
/// Example 4:
///     pluck [5L; 0L; 3L; 0L; 4L; 2L] = [0L; 1L]
///     Explanation: 0 is the smallest even value, but there are two zeros,
///     so we choose the first zero, which has the smallest index.
///
/// Constraints:
///     * The list has at most 10000 nodes.
///     * Each node value is non-negative.
let pluck (nodes: int64 list) : int64 list =
    let evens =
        nodes
        |> List.mapi (fun index value -> (value, int64 index))
        |> List.filter (fun (value, _) -> value % 2L = 0L)

    match evens with
    | [] -> []
    | _ ->
        // Tuples compare by value first, then by index.
        let (value, index) = List.min evens
        [ value; index ]
