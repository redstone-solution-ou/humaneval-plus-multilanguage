module Solution

/// Given an array of non-negative integers, returns a sorted copy of it.
/// The copy is in ascending order if the sum of the first and the last elements
/// of the given array is odd, and in descending order if that sum is even.
///
/// Note:
/// - Do not change the given array.
///
/// Examples:
/// sortArray [||] = [||]
/// sortArray [| 5L |] = [| 5L |]
/// sortArray [| 2L; 4L; 3L; 0L; 1L; 5L |] = [| 0L; 1L; 2L; 3L; 4L; 5L |]
/// sortArray [| 2L; 4L; 3L; 0L; 1L; 5L; 6L |] = [| 6L; 5L; 4L; 3L; 2L; 1L; 0L |]
let sortArray (array: int64 array) : int64 array =
    if Array.isEmpty array then
        [||]
    // The parity stays correct even if the sum wraps around.
    elif (Array.head array + Array.last array) % 2L <> 0L then
        Array.sort array
    else
        Array.sortDescending array
