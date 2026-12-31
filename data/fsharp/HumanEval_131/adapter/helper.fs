let check (c: int) (n: bigint) (expected: bigint) : unit =
    let result = digits n
    if result <> expected then
        failwithf "case %d: got %s, expected %s" c (result.ToString()) (expected.ToString())
