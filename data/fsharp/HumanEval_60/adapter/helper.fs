let check (c: int) (n: int64) (expected: int64) : unit =
    let result = sumToN n
    if result <> expected then
        failwithf "case %d: sumToN %d returned %d, expected %d" c n result expected
