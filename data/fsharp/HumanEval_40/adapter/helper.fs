let check (c: int) (numbers: int64 list) (expected: bool) : unit =
    let actual = triplesSumToZero numbers
    if actual <> expected then
        failwithf "case %d: got %b, expected %b" c actual expected
