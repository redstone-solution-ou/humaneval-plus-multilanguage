let check (c: int) (n: int64) (expected: bigint) : unit =
    let result = fibfib n
    if result <> expected then
        failwithf "case %d: fibfib %d returned %s, expected %s" c n (string result) (string expected)
