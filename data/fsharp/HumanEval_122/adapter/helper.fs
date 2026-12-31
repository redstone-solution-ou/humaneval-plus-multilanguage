let check (c: int) (arr: int64 list) (k: int64) (expected: int64) : unit =
    let result = addElements arr k
    if result <> expected then
        failwithf "case %d: addElements returned %d, expected %d" c result expected
