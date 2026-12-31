let check (c: int) (n: int64) (expected: int64) : unit =
    let actual = largestPrimeFactor n
    if actual <> expected then
        failwithf "case %d: largestPrimeFactor %d returned %d, expected %d" c n actual expected
