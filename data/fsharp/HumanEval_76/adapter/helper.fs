let check (c: int) (x: bigint) (n: bigint) (expected: bool) : unit =
    let result = isSimplePower x n
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
