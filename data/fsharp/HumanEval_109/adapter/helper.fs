let check (c: int) (arr: int64[]) (expected: bool) : unit =
    let result = moveOneBall arr

    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
