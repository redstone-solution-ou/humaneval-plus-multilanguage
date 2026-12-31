module Solution

/// <summary>
/// You're given a list of deposit and withdrawal operations on a bank account that starts with
/// a zero balance. Your task is to detect whether at any point the balance of the account falls
/// below zero, and in that case the function should return true. Otherwise it should return false.
/// </summary>
/// <example>
/// <code>
/// belowZero [1L; 2L; 3L]       // false
/// belowZero [1L; 2L; -4L; 5L]  // true
/// </code>
/// </example>
let belowZero (operations: int64 list) : bool =
    operations
    |> List.scan (+) 0L
    |> List.exists (fun balance -> balance < 0L)
