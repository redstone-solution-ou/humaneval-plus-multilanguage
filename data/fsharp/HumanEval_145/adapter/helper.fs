let check (c: int) (nums: int64 list) (expected: int64 list) : unit =
    let result = orderByPoints nums
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
