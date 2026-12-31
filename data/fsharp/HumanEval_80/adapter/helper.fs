let check (c: int) (s: string) (expected: bool) : unit =
    let result = isHappy s
    if result <> expected then
        failwithf "case %d: isHappy %A returned %b, expected %b" c s result expected
