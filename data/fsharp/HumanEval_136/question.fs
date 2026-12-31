module Solution

/// <summary>
/// Returns a pair (a, b), where a is the largest of the negative integers
/// and b is the smallest of the positive integers in the list.
/// If there are no negative or no positive integers, the corresponding
/// component is None.
/// </summary>
/// <example>
/// <code>
/// largestSmallestIntegers [2L; 4L; 1L; 3L; 5L; 7L] = (None, Some 1L)
/// largestSmallestIntegers [] = (None, None)
/// largestSmallestIntegers [0L] = (None, None)
/// </code>
/// </example>
let largestSmallestIntegers (numbers: int64 list) : int64 option * int64 option =
    failwith "not implemented"
