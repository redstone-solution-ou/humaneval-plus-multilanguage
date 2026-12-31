module Solution

/// The Brazilian factorial is defined as:
/// brazilianFactorial n = n! * (n-1)! * (n-2)! * ... * 1!
/// where n > 0
///
/// For example:
/// > specialFactorial 4L
/// 288I
///
/// The function receives an integer as input and returns the special
/// factorial of this integer.
let specialFactorial (n: int64) : bigint =
    let rec loop (i: int64) (factorial: bigint) (product: bigint) : bigint =
        if i > n then
            product
        else
            let nextFactorial = factorial * bigint i
            loop (i + 1L) nextFactorial (product * nextFactorial)

    loop 1L 1I 1I
