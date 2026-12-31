let check (c: int) (arr: int64 list) (expected: int64 list) : unit =
    let result = sortArray arr
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
