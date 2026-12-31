let check (c: int) (num: string) (expected: int64) : unit =
    let result = hexKey num
    if result <> expected then
        failwithf "case %d: hexKey %A returned %d, expected %d" c num result expected
