let check (c: int) (array: int64 array) (expected: int64 array) : unit =
    let result = sortArray array
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
