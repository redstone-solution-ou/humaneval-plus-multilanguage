let check (c: int) (text: string) (expected: int64) : unit =
    let actual = countDistinctCharacters text
    if actual <> expected then
        failwithf "case %d: got %d, expected %d" c actual expected
