let check (c: int) (n: int64) (expected: bigint) : unit =
    let result = fib4 n
    if result <> expected then
        failwithf "case %d: fib4 %d returned %s, expected %s" c n (result.ToString()) (expected.ToString())
