let check (c: int) (x: int64) (y: int64) (expected: int64) : unit =
    let result = chooseNum x y
    if result <> expected then
        failwithf "case %d: chooseNum %d %d returned %d, expected %d" c x y result expected
