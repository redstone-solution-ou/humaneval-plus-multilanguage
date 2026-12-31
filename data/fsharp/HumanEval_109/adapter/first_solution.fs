module Solution

/// <summary>
/// Determines whether an array of N integers, given in arbitrary order, can be
/// sorted in non-decreasing order by performing only right shift operations,
/// any number of times (including zero).
///
/// One right shift operation moves every element of the array by one position
/// to the right; the last element moves to the start of the array (index 0).
///
/// Returns true if the sorted array can be obtained this way, and false otherwise.
/// If the array is empty, returns true.
///
/// Note: the elements of the array are guaranteed to be unique.
/// </summary>
/// <example>
/// <code>
/// moveOneBall [| 3L; 4L; 5L; 1L; 2L |] // true
/// </code>
/// Explanation: after 2 right shift operations, the array is in non-decreasing order.
/// <code>
/// moveOneBall [| 3L; 5L; 4L; 1L; 2L |] // false
/// </code>
/// Explanation: no number of right shift operations puts the array in non-decreasing order.
/// </example>
let moveOneBall (arr: int64[]) : bool =
    // A rotation of a sorted array has at most one descent, viewed cyclically.
    let n = arr.Length

    let descents =
        seq { 0 .. n - 1 }
        |> Seq.filter (fun i -> arr[i] > arr[(i + 1) % n])
        |> Seq.length

    descents <= 1
