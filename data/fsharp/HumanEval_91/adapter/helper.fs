let check (c: int) (text: string) (expected: int64) : unit =
    let result = isBored text
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
