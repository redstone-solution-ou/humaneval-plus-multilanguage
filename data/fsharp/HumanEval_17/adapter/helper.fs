let check (c: int) (musicString: string) (expected: int64 list) : unit =
    let result = parseMusic musicString
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
