let check (c: int) (dictionary: Map<string, obj>) (expected: bool) : unit =
    let result = checkDictCase dictionary
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
