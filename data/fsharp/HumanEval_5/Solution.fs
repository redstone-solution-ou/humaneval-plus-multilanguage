module Solution

/// <summary>
/// Inserts the number <c>delimiter</c> between every two consecutive elements of the list <c>numbers</c>.
/// </summary>
/// <example>
/// <code>
/// intersperse 4L []             // []
/// intersperse 4L [1L; 2L; 3L]   // [1L; 4L; 2L; 4L; 3L]
/// </code>
/// </example>
let intersperse (delimiter: int64) (numbers: int64 list) : int64 list =
    match numbers with
    | [] -> []
    | first :: rest -> first :: List.collect (fun number -> [ delimiter; number ]) rest
