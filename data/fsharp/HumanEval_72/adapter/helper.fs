let check (c: int) (q: int64 list) (w: int64) (expected: bool) : unit =
    let result = willItFly q w
    if result <> expected then
        failwithf "case %d: willItFly %A %d returned %b, expected %b" c q w result expected
