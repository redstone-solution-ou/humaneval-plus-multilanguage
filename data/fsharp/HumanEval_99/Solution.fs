module Solution

open System
open System.Globalization
open System.Numerics

/// <summary>
/// Takes a string that represents a number and returns the closest integer to it.
/// If the number is equidistant from two integers, rounds it away from zero.
/// </summary>
/// <remarks>
/// Rounding away from zero means that if the given number is equidistant
/// from two integers, the one to return is the one that is the farthest
/// from zero. For example, <c>closestInteger "14.5"</c> should return
/// <c>15I</c> and <c>closestInteger "-14.5"</c> should return <c>-15I</c>.
/// </remarks>
/// <example>
/// <code>
/// closestInteger "10"   // 10I
/// closestInteger "15.3" // 15I
/// </code>
/// </example>
let closestInteger (value: string) : bigint =
    // The decimal text is read exactly (no float), so each digit counts.
    let text = value.Trim().Replace("_", "")
    let negative = text.StartsWith "-"
    let unsigned = if text.StartsWith "-" || text.StartsWith "+" then text.Substring 1 else text

    let mantissa, exponent =
        match unsigned.IndexOfAny [| 'e'; 'E' |] with
        | -1 -> unsigned, 0
        | i -> unsigned.Substring(0, i), Int32.Parse(unsigned.Substring(i + 1), CultureInfo.InvariantCulture)

    let whole, fraction =
        match mantissa.IndexOf '.' with
        | -1 -> mantissa, ""
        | i -> mantissa.Substring(0, i), mantissa.Substring(i + 1)

    let digits = whole + fraction

    if digits = "" || digits |> Seq.exists (fun ch -> ch < '0' || ch > '9') then
        raise (FormatException(sprintf "not a number: %s" value))

    let number = BigInteger.Parse(digits, CultureInfo.InvariantCulture)
    // The number is number / 10^scale.
    let scale = fraction.Length - exponent

    let magnitude =
        if scale <= 0 then
            number * BigInteger.Pow(10I, -scale)
        else
            let divisor = BigInteger.Pow(10I, scale)
            let quotient = BigInteger.Divide(number, divisor)
            let remainder = number - quotient * divisor
            if remainder * 2I >= divisor then quotient + 1I else quotient

    if negative then -magnitude else magnitude
