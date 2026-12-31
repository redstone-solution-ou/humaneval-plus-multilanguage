let check (c: int) (s: string) (expected: int64) : unit =
    let result: int64 = digitSum s
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
