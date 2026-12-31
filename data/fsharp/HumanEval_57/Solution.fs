module Solution

/// Returns true if the elements of the list are monotonically increasing or decreasing.
/// Equal neighbouring elements are allowed in both directions.
///
/// >>> monotonic [ 1L; 2L; 4L; 20L ]
/// true
/// >>> monotonic [ 1L; 20L; 4L; 10L ]
/// false
/// >>> monotonic [ 4L; 1L; 0L; -10L ]
/// true
let monotonic (l: int64 list) : bool =
    let pairs = List.pairwise l
    List.forall (fun (a, b) -> a <= b) pairs
    || List.forall (fun (a, b) -> a >= b) pairs
