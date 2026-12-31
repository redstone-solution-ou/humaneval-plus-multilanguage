let check (c: int) (numbers: int64 list) (delimiter: int64) (expected: int64 list) : unit =
    let result = intersperse delimiter numbers
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
