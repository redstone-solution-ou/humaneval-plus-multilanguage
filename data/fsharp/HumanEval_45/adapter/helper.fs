let closeTo (result: float) (expected: float) : bool =
    if Double.IsFinite expected then
        abs (result - expected) <= 1e-06 + 1e-7 * abs expected
    else
        result.Equals(expected)

let check (c: int) (a: float) (h: float) (expected: float) : unit =
    let result: float = triangleArea a h
    if not (closeTo result expected) then
        failwithf "case %d: triangleArea returned %.17g, expected %.17g" c result expected
