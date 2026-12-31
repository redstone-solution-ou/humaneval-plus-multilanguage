let check (c: int) (word: string) (pattern: string) (expected: bool) : unit =
    let result = cycPatternCheck word pattern

    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
