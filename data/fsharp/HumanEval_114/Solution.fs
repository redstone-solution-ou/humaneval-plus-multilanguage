module Solution

/// Given a list of integers `nums`, finds the minimum sum of any non-empty
/// contiguous sub-list of `nums`. The input list is never empty.
///
/// Examples:
///
///     minSubArraySum [2L; 3L; 4L; 1L; 2L; 4L] = 1L
///     minSubArraySum [-1L; -2L; -3L] = -6L
let minSubArraySum (nums: int64 list) : int64 =
    match nums with
    | [] -> invalidArg (nameof nums) "The list must not be empty."
    | head :: tail ->
        // `current` is the minimum sum of a sub-list that ends at the current item.
        let _, best =
            tail
            |> List.fold
                (fun (current, best) x ->
                    let next = min x (current + x)
                    next, min best next)
                (head, head)
        best
