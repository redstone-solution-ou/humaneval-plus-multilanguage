let check (c: int) (text: string) (expected: int64) : unit =
    let result = strlen text

    if result <> expected then
        failwithf "case %d: strlen %A returned %d, expected %d" c text result expected
