module Solution

open System
open System.Globalization

/// A real number, given as an integer, a float, or a string.
/// In a string, the decimal separator is either '.' or ','.
type RealNumber =
    | Integer of bigint
    | Float of float
    | Text of string

let private parseFloat (s: string) : float =
    Double.Parse(s, NumberStyles.Float, CultureInfo.InvariantCulture)

let private toFloat (number: RealNumber) : float =
    match number with
    // Parsing the digits rounds to the nearest float.
    | Integer n -> parseFloat (n.ToString(CultureInfo.InvariantCulture))
    | Float x -> x
    | Text s -> parseFloat (s.Replace(',', '.'))

/// Takes two real numbers, each given as an integer, a float, or a string,
/// and returns the larger one, unchanged, in the form in which it was given.
/// Returns None if the values are equal.
///
/// The numbers are compared by their values as floats.
/// Note: if a real number is given as a string, its decimal separator
/// might be '.' or ','.
///
/// Examples:
///     compareOne (Integer 1I) (Float 2.5) = Some (Float 2.5)
///     compareOne (Integer 1I) (Text "2,3") = Some (Text "2,3")
///     compareOne (Text "5,1") (Text "6") = Some (Text "6")
///     compareOne (Text "1") (Integer 1I) = None
let compareOne (a: RealNumber) (b: RealNumber) : RealNumber option =
    let x = toFloat a
    let y = toFloat b
    if x = y then None
    elif x > y then Some a
    else Some b
