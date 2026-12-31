let check (c: int) (number: int64) (need: int64) (remaining: int64) (expected: int64 * int64) : unit =
    let result = eat number need remaining
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
