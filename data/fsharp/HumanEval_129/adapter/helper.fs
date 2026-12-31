let check (c: int) (grid: int64 list list) (k: int64) (expected: int64 list) : unit =
    let result = minPath grid k
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
