let check (c: int) (n: int64) (expected: int64 list) : unit =
    let result = factorize n
    if result <> expected then
        failwithf "case %d: factorize %d returned %A, expected %A" c n result expected
