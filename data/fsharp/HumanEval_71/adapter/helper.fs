let check (c: int) (sideA: float) (sideB: float) (sideC: float) (expected: float) : unit =
    let result = triangleArea sideA sideB sideC
    if not (abs (result - expected) <= 1e-06 + 1e-7 * abs expected) then
        failwithf "case %d: got %A, expected %A" c result expected
