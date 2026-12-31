let check (c: int) (numbers: Number list) (expected: int64) : unit =
    let result = doubleTheDifference numbers
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
