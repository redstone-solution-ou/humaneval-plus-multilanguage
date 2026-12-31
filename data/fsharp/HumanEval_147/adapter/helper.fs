let check (c: int) (n: int64) (expected: int64) : unit =
    let result = getMaxTriples n
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
