let check (c: int) (date: string) (expected: bool) : unit =
    let result = validDate date
    if result <> expected then
        failwithf "case %d: validDate %A returned %b, expected %b" c date result expected
