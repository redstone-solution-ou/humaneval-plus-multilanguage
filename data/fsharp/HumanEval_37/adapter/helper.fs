let check (c: int) (l: int64 list) (expected: int64 list) : unit =
    let result = sortEven l
    if result <> expected then
        failwithf "case %d: sortEven returned %A, expected %A" c result expected
