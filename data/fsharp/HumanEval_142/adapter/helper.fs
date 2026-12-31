let check (c: int) (numbers: int64 list) (expected: bigint) : unit =
    let actual = sumSquares numbers
    if actual <> expected then
        failwithf "case %d: got %s, expected %s" c (actual.ToString()) (expected.ToString())
