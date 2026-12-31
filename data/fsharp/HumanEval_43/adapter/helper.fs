let check (c: int) (numbers: int64 list) (expected: bool) : unit =
    let result = pairsSumToZero numbers
    if result <> expected then
        failwithf "case %d: pairsSumToZero %A returned %b, expected %b" c numbers result expected
