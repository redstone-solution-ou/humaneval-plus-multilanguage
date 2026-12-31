let check (c: int) (nodes: int64 list) (expected: int64 list) : unit =
    let result = pluck nodes
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
