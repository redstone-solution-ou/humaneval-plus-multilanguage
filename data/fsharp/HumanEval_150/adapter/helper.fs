let check (c: int) (n: int64) (x: int64) (y: int64) (expected: int64) : unit =
    let result = xOrY n x y
    if result <> expected then
        failwithf "case %d: xOrY %d %d %d returned %d, expected %d" c n x y result expected
