let check (c: int) (brackets: string) (expected: bool) : unit =
    let result = isNested brackets
    if result <> expected then
        failwithf "case %d: isNested %A returned %b, expected %b" c brackets result expected
