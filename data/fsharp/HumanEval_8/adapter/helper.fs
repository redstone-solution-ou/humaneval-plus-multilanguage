let check (c: int) (numbers: int64 list) (expected: int64 * int64) : unit =
    let result = sumProduct numbers
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
