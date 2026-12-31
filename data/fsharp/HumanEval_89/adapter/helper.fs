let check (c: int) (s: string) (expected: string) : unit =
    let actual = encrypt s
    if actual <> expected then
        failwithf "case %d: got %A, expected %A" c actual expected
