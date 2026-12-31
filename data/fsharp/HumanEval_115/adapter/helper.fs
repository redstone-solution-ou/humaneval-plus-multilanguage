let check (c: int) (grid: int64 list list) (capacity: int64) (expected: int64) : unit =
    let result = maxFill grid capacity
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
