let check (c: int) (brackets: string) (expected: bool) : unit =
    let result = correctBracketing brackets
    if result <> expected then
        failwithf "case %d: correctBracketing %A returned %b, expected %b" c brackets result expected
