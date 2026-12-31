let closeTo (expected: float) (result: float) : bool =
    result = expected
    || (Double.IsFinite expected
        && abs (result - expected) <= 1e-06 + 1e-7 * abs expected)

let check (c: int) (numbers: float list) (expected: float) : unit =
    let result = maxElement numbers
    if not (closeTo expected result) then
        failwithf "case %d: got %A, expected %A" c result expected
