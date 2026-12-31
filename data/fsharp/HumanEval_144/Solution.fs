module Solution

/// Parses a fraction in the format `numerator/denominator`.
let private parseFraction (s: string) : bigint * bigint =
    match s.Split('/') with
    | [| numerator; denominator |] ->
        System.Numerics.BigInteger.Parse(numerator), System.Numerics.BigInteger.Parse(denominator)
    | _ -> invalidArg (nameof s) "expected a fraction in the format numerator/denominator"

/// Simplifies the expression x * n, where x and n are fractions.
/// Returns true if x * n evaluates to a whole number, and false otherwise.
///
/// Both x and n are string representations of a fraction, in the format
/// `numerator/denominator`, where both the numerator and the denominator are
/// positive whole numbers.
///
/// You can assume that x and n are valid fractions, and that neither has zero
/// as its denominator.
///
/// Examples:
///
///     simplify "1/5" "5/1" = true
///     simplify "1/6" "2/1" = false
///     simplify "7/10" "10/2" = false
let simplify (x: string) (n: string) : bool =
    let xNumerator, xDenominator = parseFraction x
    let nNumerator, nDenominator = parseFraction n
    (xNumerator * nNumerator) % (xDenominator * nDenominator) = 0I
