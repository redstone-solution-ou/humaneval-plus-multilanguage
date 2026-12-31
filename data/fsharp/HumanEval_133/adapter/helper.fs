let check (c: int) (lst: float list) (expected: int64) : unit =
    let result = sumSquares lst
    if result <> expected then
        failwithf "case %d: sumSquares %A returned %d, expected %d" c lst result expected
