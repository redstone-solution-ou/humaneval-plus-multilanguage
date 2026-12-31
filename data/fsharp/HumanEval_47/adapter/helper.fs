let isClose (result: float) (expected: float) : bool =
    abs (result - expected) <= 1e-06 + 1e-7 * abs expected

let check (c: int) (values: float list) (expected: float) : unit =
    let result = median values

    if not (isClose result expected) then
        failwithf "case %d: got %.17g, expected %.17g" c result expected
