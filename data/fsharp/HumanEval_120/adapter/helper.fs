let check (c: int) (arr: int64 list) (k: int64) (expected: int64 list) : unit =
    let result = maximum arr k
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
