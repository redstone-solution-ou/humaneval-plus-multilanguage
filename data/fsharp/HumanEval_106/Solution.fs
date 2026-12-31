module Solution

/// Returns a list of size n, such that the value of the element for each i is
/// the factorial of i if i is even, or the sum of the numbers from 1 to i otherwise.
/// i starts from 1.
/// The factorial of i is the multiplication of the numbers from 1 to i (1 * 2 * ... * i).
///
/// Example:
///     f 5L = [1I; 2I; 6I; 24I; 15I]
let f (n: int64) : bigint list =
    [ 1L .. n ]
    |> List.scan (fun (fact: bigint, sum: bigint) (i: int64) -> (fact * bigint i, sum + bigint i)) (1I, 0I)
    |> List.tail
    |> List.mapi (fun index (fact, sum) -> if index % 2 = 1 then fact else sum)
