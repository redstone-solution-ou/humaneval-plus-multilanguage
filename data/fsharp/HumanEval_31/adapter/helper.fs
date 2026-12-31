let check (c: int) (n: int64) (expected: bool) : unit =
    let result = isPrime n
    if result <> expected then
        failwithf "case %d: isPrime %d returned %b, expected %b" c n result expected
