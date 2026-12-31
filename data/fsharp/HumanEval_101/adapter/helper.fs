let check (c: int) (s: string) (expected: string list) : unit =
    let result = wordsString s
    if result <> expected then
        failwithf "case %d: wordsString %A returned %A, expected %A" c s result expected
