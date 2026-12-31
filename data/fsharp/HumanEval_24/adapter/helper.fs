let check (c: int) (n: int64) (expected: int64) : unit =
    let result = largestDivisor n
    if result <> expected then
        failwithf "case %d: largestDivisor %d returned %d, expected %d" c n result expected
