let check (c: int) (numbers: int64 list) (expected: int64 list) : unit =
    let result = removeDuplicates numbers
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
