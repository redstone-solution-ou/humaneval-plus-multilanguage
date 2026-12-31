let check (c: int) (n: int64) (expected: int64) : unit =
    let result = fib n
    if result <> expected then
        failwithf "case %d: fib %d returned %d, expected %d" c n result expected
