let check (c: int) (s: string) (expected: int64) : unit =
    let result = vowelsCount s

    if result <> expected then
        failwithf "case %d: vowelsCount %A returned %d, expected %d" c s result expected
