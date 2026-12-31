module Solution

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
    failwith "not implemented"
