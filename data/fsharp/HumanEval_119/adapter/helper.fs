let check (c: int) (parts: string list) (expected: string) : unit =
    let result = matchParens parts
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
