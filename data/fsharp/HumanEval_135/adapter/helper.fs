let check (c: int) (numbers: float list) (expected: int64) : unit =
    let result = canArrange numbers
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
