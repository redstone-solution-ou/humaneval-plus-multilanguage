let check (c: int) (values: obj list) (expected: int64 list) : unit =
    let result = filterIntegers values
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
