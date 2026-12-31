let check (c: int) (a: bigint) (expected: bool) : unit =
    let result = isCube a
    if result <> expected then
        failwithf "case %d: isCube returned %b, expected %b" c result expected
