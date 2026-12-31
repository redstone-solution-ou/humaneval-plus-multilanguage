module Solution

/// <summary>
/// For a given list of integers, returns a tuple consisting of the sum and the product
/// of all the integers in the list.
/// The empty sum should be equal to 0 and the empty product should be equal to 1.
/// </summary>
/// <example>
/// <code>
/// sumProduct [] // (0L, 1L)
/// sumProduct [1L; 2L; 3L; 4L] // (10L, 24L)
/// </code>
/// </example>
let sumProduct (numbers: int64 list) : int64 * int64 =
    List.sum numbers, List.fold (*) 1L numbers
