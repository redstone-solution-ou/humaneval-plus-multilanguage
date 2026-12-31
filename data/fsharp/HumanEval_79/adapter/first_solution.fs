module Solution

/// Prepends the binary digits of a non-negative integer to the accumulator.
let rec private binaryDigits (n: bigint) (acc: char list) : char list =
    let digits = (if n.IsEven then '0' else '1') :: acc
    if n < 2I then digits else binaryDigits (n / 2I) digits

/// <summary>
/// Converts a non-negative integer, given in decimal form, to binary format.
/// The result is a string in which each character represents a binary digit,
/// '0' or '1'.
///
/// There is an extra couple of characters "db" at the beginning and at the end
/// of the string. The extra characters are there to help with the format.
/// </summary>
/// <example>
/// <code>
/// decimalToBinary 15I   // returns "db1111db"
/// decimalToBinary 32I   // returns "db100000db"
/// </code>
/// </example>
let decimalToBinary (number: bigint) : string =
    let digits = binaryDigits number [] |> List.toArray |> System.String
    "db" + digits + "db"
