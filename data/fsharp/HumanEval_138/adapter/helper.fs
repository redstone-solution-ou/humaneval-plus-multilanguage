let check (c: int) (n: int64) (expected: bool) : unit =
    let result = isEqualToSumEven n
    if result <> expected then
        failwithf "case %d: isEqualToSumEven %d returned %b, expected %b" c n result expected
