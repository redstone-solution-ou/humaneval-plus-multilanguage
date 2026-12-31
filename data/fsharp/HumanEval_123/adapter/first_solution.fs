module Solution

/// <summary>
/// Given a positive integer <c>n</c>, returns a sorted list of the odd numbers in its Collatz sequence.
///
/// The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined
/// as follows: start with any positive integer n. Then each term is obtained from the
/// previous term as follows: if the previous term is even, the next term is one half of
/// the previous term. If the previous term is odd, the next term is 3 times the previous
/// term plus 1. The conjecture is that no matter what value of n, the sequence will always reach 1.
/// </summary>
/// <remarks>
/// 1. The Collatz sequence of 1 is [1].
/// 2. The returned list is sorted in increasing order.
/// </remarks>
/// <example>
/// The Collatz sequence for 5 is [5; 16; 8; 4; 2; 1], so the odd numbers are only 1 and 5:
/// <code>
/// getOddCollatz 5I // [1I; 5I]
/// </code>
/// </example>
let getOddCollatz (n: bigint) : bigint list =
    let rec collect (odds: bigint list) (current: bigint) : bigint list =
        if current.IsOne then current :: odds
        elif current.IsEven then collect odds (current / 2I)
        else collect (current :: odds) (3I * current + 1I)

    collect [] n |> List.sort
