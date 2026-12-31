let check (c: int) (a: int64) (b: int64) (expected: int64) : unit =
    let result = greatestCommonDivisor a b

    if result <> expected then
        failwithf "case %d: greatestCommonDivisor %d %d returned %d, expected %d" c a b result expected
