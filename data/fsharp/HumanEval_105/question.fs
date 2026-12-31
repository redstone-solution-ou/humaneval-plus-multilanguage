module Solution

/// <summary>
/// Given a list of integers, keeps the integers that are between 1 and 9 inclusive,
/// sorts them, reverses the resulting list, and then replaces each digit by its
/// corresponding name from
/// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
/// </summary>
/// <example>
/// <code>
/// byLength [2L; 1L; 1L; 4L; 5L; 8L; 2L; 3L]
/// // sort    -> [1L; 1L; 2L; 2L; 3L; 4L; 5L; 8L]
/// // reverse -> [8L; 5L; 4L; 3L; 2L; 2L; 1L; 1L]
/// // returns ["Eight"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
///
/// // If the list is empty, returns an empty list:
/// byLength []
/// // returns []
///
/// // If the list has any strange number, ignores it:
/// byLength [1L; -1L; 55L]
/// // sort    -> [-1L; 1L; 55L]
/// // reverse -> [55L; 1L; -1L]
/// // returns ["One"]
/// </code>
/// </example>
let byLength (arr: int64 list) : string list =
    failwith "not implemented"
