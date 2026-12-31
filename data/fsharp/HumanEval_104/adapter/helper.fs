let check (c: int) (x: int64 list) (expected: int64 list) : unit =
    let result = uniqueDigits x
    if result <> expected then
        failwithf "case %d: uniqueDigits returned %A, expected %A" c result expected
