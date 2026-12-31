let check (c: int) (operations: int64 list) (expected: bool) : unit =
    let result = belowZero operations
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
