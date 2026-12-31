module Solution

let private tryReduce (reduction: int64 -> int64 -> int64) (items: int64 list) : int64 option =
    match items with
    | [] -> None
    | _ -> Some(List.reduce reduction items)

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
    let largestNegative = numbers |> List.filter (fun n -> n < 0L) |> tryReduce max
    let smallestPositive = numbers |> List.filter (fun n -> n > 0L) |> tryReduce min
    (largestNegative, smallestPositive)
