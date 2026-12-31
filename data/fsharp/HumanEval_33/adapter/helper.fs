let check (c: int) (xs: int64 list) (expected: int64 list) : unit =
    let result = sortThird xs
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
