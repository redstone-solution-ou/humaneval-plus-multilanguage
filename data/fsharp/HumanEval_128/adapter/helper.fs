let check (c: int) (arr: int64 list) (expected: int64 option) : unit =
    let result = prodSigns arr
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
