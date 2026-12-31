let isClose (result: float) (expected: float) : bool =
    result = expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

let check (c: int) (numbers: float list) (expected: float * float) : unit =
    let result = findClosestElements numbers
    let (r1, r2) = result
    let (e1, e2) = expected
    if not (isClose r1 e1 && isClose r2 e2) then
        failwithf "case %d: got %O, expected %O" c result expected
