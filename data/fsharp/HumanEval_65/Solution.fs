module Solution

/// Circularly shifts the digits of the non-negative integer `x` to the right
/// by `shift` places, and returns the result as a string.
/// If `shift` is greater than the number of digits, returns the digits reversed.
///
/// Examples:
///
///     circularShift 12I 1I = "21"
///     circularShift 12I 2I = "12"
let circularShift (x: bigint) (shift: bigint) : string =
    let digits = x.ToString()

    if shift > bigint digits.Length then
        System.String(Array.rev (digits.ToCharArray()))
    else
        let split = digits.Length - int shift
        digits.Substring split + digits.Substring(0, split)
