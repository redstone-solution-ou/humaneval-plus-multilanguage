let check (c: int) (a: int64) (expected: bool) : unit =
    let result = isMultiplyPrime a
    if result <> expected then
        failwithf "case %d: isMultiplyPrime %d returned %b, expected %b" c a result expected
