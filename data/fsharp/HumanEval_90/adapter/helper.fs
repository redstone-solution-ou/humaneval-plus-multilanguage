let check (c: int) (lst: int64 list) (expected: int64 option) : unit =
    let result = nextSmallest lst
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
