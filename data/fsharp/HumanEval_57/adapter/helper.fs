let check (c: int) (l: int64 list) (expected: bool) : unit =
    let result = monotonic l
    if result <> expected then
        failwithf "case %d: monotonic %A returned %b, expected %b" c l result expected
