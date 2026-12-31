let check (c: int) (side1: float) (side2: float) (side3: float) (expected: bool) : unit =
    let result = rightAngleTriangle side1 side2 side3
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
