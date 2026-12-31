let check (c: int) (numbers: int64 list) (expected: int64 option * int64 option) : unit =
    let result = largestSmallestIntegers numbers
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
