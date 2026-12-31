let check (c: int) (l1: int64 list) (l2: int64 list) (expected: int64 list) : unit =
    let result = common l1 l2
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
