module Solution

let private isEven (n: int64) : bool = n % 2L = 0L

let private countWhere (predicate: int64 -> bool) (items: int64 list) : int =
    items |> List.filter predicate |> List.length

/// <summary>
/// Determines whether it is possible to exchange elements between two lists of
/// numbers so that <c>lst1</c> becomes a list of only even numbers.
/// </summary>
/// <remarks>
/// There is no limit on the number of elements exchanged between <c>lst1</c> and <c>lst2</c>.
/// It is assumed that the input lists are non-empty.
/// </remarks>
/// <param name="lst1">The list whose elements must all become even.</param>
/// <param name="lst2">The list to exchange elements with.</param>
/// <returns>
/// <c>"YES"</c> if exchanging elements can make all the elements of <c>lst1</c> even;
/// otherwise, <c>"NO"</c>.
/// </returns>
/// <example>
/// <code>
/// exchange [1L; 2L; 3L; 4L] [1L; 2L; 3L; 4L] // "YES"
/// exchange [1L; 2L; 3L; 4L] [1L; 5L; 3L; 4L] // "NO"
/// </code>
/// </example>
let exchange (lst1: int64 list) (lst2: int64 list) : string =
    let oddsToReplace = countWhere (isEven >> not) lst1
    let evensAvailable = countWhere isEven lst2
    if evensAvailable >= oddsToReplace then "YES" else "NO"
