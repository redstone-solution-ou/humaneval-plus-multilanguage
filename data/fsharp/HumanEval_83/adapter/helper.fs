let check (c: int) (n: int64) (expected: bigint) : unit =
    let result = startsOneEnds n
    if result <> expected then
        failwithf "case %d: got %s, expected %s" c (result.ToString()) (expected.ToString())
