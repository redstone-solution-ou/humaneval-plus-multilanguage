module Solution

/// <summary>
/// Given a positive integer <c>n</c>, returns the count of the <c>n</c>-digit
/// positive integers that start or end with 1.
/// </summary>
let startsOneEnds (n: int64) : bigint =
    if n = 1L then
        1I
    else
        // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
        18I * bigint.Pow(10I, int (n - 2L))
