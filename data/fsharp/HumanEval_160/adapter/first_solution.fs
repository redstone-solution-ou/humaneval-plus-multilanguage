module Solution

/// Raises a non-negative base to a non-negative exponent.
let private power (b: bigint) (e: bigint) : bigint =
    if e.IsZero then 1I
    elif b.IsZero || b.IsOne then b
    else bigint.Pow(b, int e)

/// Evaluates a chain of "**" (right-associative), and returns the remaining input.
let rec private evalPower (ops: string list) (nums: bigint list) : bigint * string list * bigint list =
    match ops, nums with
    | "**" :: opsTail, b :: numsTail ->
        let e, opsRest, numsRest = evalPower opsTail numsTail
        power b e, opsRest, numsRest
    | _, n :: numsTail -> n, ops, numsTail
    | _, [] -> invalidArg "operands" "not enough operands"

/// Evaluates a chain of "*" and "//" (left-associative), and returns the remaining input.
let private evalTerm (ops: string list) (nums: bigint list) : bigint * string list * bigint list =
    let rec loop (acc: bigint) (ops: string list) (nums: bigint list) =
        match ops with
        | "*" :: opsTail ->
            let factor, opsRest, numsRest = evalPower opsTail nums
            loop (acc * factor) opsRest numsRest
        | "//" :: opsTail ->
            // Both sides are non-negative here, so truncation is floor division.
            let divisor, opsRest, numsRest = evalPower opsTail nums
            loop (acc / divisor) opsRest numsRest
        | _ -> acc, ops, nums

    let first, opsRest, numsRest = evalPower ops nums
    loop first opsRest numsRest

/// <summary>
/// Builds an algebraic expression from a list of operators and a list of integers,
/// and returns the value of this expression.
/// </summary>
/// <remarks>
/// The basic algebra operations:
///
/// - Addition ( "+" )
/// - Subtraction ( "-" )
/// - Multiplication ( "*" )
/// - Floor division ( "//" )
/// - Exponentiation ( "**" )
///
/// The usual precedence applies: "**" binds tightest and is right-associative, then come
/// "*" and "//", then "+" and "-", which are all left-associative.
///
/// Notes:
///
/// - The length of <c>operators</c> is equal to the length of <c>operands</c> minus one.
/// - <c>operands</c> is a list of non-negative integers.
/// - <c>operators</c> has at least one operator, and <c>operands</c> has at least two operands.
/// </remarks>
/// <example>
/// <code>
/// // 2 + 3 * 4 - 5 = 9
/// doAlgebra [ "+"; "*"; "-" ] [ 2L; 3L; 4L; 5L ] // 9I
/// </code>
/// </example>
let doAlgebra (operators: string list) (operands: int64 list) : bigint =
    let rec loop (acc: bigint) (ops: string list) (nums: bigint list) : bigint =
        match ops with
        | [] -> acc
        | "+" :: opsTail ->
            let term, opsRest, numsRest = evalTerm opsTail nums
            loop (acc + term) opsRest numsRest
        | "-" :: opsTail ->
            let term, opsRest, numsRest = evalTerm opsTail nums
            loop (acc - term) opsRest numsRest
        | op :: _ -> invalidArg "operators" ("unknown operator: " + op)

    let first, opsRest, numsRest =
        evalTerm operators (operands |> List.map (fun (n: int64) -> bigint n))

    loop first opsRest numsRest
