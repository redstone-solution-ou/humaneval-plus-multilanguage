let check (c: int) (n: int64) (expected: int64) : unit =
    let result = carRaceCollision n
    if result <> expected then
        failwithf "case %d: carRaceCollision returned %d, expected %d" c result expected
