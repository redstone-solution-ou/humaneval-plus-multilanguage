/// Returns the odd numbers in the Collatz sequence of a positive integer, sorted in increasing order.
///
/// The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined
/// as follows: start with any positive integer `n`. Then each term is obtained from the
/// previous term as follows: if the previous term is even, the next term is one half of
/// the previous term. If the previous term is odd, the next term is 3 times the previous
/// term plus 1. The conjecture is that no matter what value of `n`, the sequence will
/// always reach 1.
///
/// - Note: The Collatz sequence of 1 is `[1]`.
/// - Note: Every odd number in the sequence fits in an `Int`, but an even term may exceed `Int.max`.
///
/// Example:
/// ```swift
/// getOddCollatz(5) // [1, 5]
/// // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers are only 1 and 5.
/// ```
///
/// - Parameter n: The positive integer that starts the sequence.
/// - Returns: The odd numbers of the sequence, in increasing order.
func getOddCollatz(_ n: Int) -> [Int] {
    precondition(n > 0, "n must be positive")
    var term = UInt(n)
    var odds: [Int] = [1]
    while term != 1 {
        if term % 2 == 0 {
            term /= 2
        } else {
            odds.append(Int(term))
            // (3 * term + 1) / 2, computed without overflow: 3 * term + 1 is always even.
            term += term / 2 + 1
        }
    }
    return odds.sorted()
}
