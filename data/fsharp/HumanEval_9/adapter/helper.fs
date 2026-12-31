let check (c: int) (numbers: int64 list) (expected: int64 list) : unit =
    let result = rollingMax numbers
    if result <> expected then
        failwithf "case %d: rollingMax returned %A, expected %A" c result expected
