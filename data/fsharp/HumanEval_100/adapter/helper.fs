let check (c: int) (n: int64) (expected: int64 list) : unit =
    let result = makeAPile n
    if result <> expected then
        failwithf "case %d: makeAPile %d returned %A, expected %A" c n result expected
