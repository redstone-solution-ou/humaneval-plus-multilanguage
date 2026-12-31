module Solution

open System
open System.Globalization

/// <summary>
/// Takes a string that represents a number and returns the closest integer to it.
/// If the number is equidistant from two integers, rounds it away from zero.
/// </summary>
/// <remarks>
/// Rounding away from zero means that if the given number is equidistant
/// from two integers, the one to return is the one that is the farthest
/// from zero. For example, <c>closestInteger "14.5"</c> should return
/// <c>15I</c> and <c>closestInteger "-14.5"</c> should return <c>-15I</c>.
///
/// The number is read as a <c>float</c> (double precision, with "." as the
/// decimal separator), and the result is the exact integer value of the
/// rounded <c>float</c>, however large it is.
/// </remarks>
/// <example>
/// <code>
/// closestInteger "10"   // 10I
/// closestInteger "15.3" // 15I
/// closestInteger "1e23" // 99999999999999991611392I
/// </code>
/// </example>
let closestInteger (value: string) : bigint =
    let number = Double.Parse(value, NumberStyles.Float, CultureInfo.InvariantCulture)
    let rounded = Math.Round(number, MidpointRounding.AwayFromZero)
    System.Numerics.BigInteger(rounded)
