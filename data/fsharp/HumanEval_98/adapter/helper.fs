let check (c: int) (s: string) (expected: int64) : unit =
    let result = countUpper s
    if result <> expected then
        failwithf "case %d: countUpper %A returned %d, expected %d" c s result expected
