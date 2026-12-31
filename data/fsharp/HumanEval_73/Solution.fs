module Solution

/// <summary>
/// Given an array of integers, finds the minimum number of elements that need to be
/// changed to make the array palindromic. A palindromic array is an array that reads
/// the same backwards and forwards. In one change, you can change one element to any
/// other element.
/// </summary>
/// <example>
/// <code>
/// smallestChange [| 1L; 2L; 3L; 5L; 4L; 7L; 9L; 6L |] = 4L
/// smallestChange [| 1L; 2L; 3L; 4L; 3L; 2L; 2L |] = 1L
/// smallestChange [| 1L; 2L; 3L; 2L; 1L |] = 0L
/// </code>
/// </example>
let smallestChange (arr: int64[]) : int64 =
    let n = arr.Length

    Seq.init (n / 2) id
    |> Seq.filter (fun i -> arr.[i] <> arr.[n - 1 - i])
    |> Seq.length
    |> int64
