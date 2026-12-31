let check (c: int) (l: int64 list) (expected: int64 list) : unit =
    let result = incrList l
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
