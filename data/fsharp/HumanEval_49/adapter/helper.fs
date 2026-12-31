let check (c: int) (n: int64) (p: int64) (expected: int64) : unit =
    let result = modp n p
    if result <> expected then
        failwithf "case %d: modp %d %d returned %d, expected %d" c n p result expected
