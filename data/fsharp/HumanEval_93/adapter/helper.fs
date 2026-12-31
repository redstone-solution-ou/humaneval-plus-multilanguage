let check (c: int) (message: string) (expected: string) : unit =
    let result = encode message
    if result <> expected then
        failwithf "case %d: encode returned %A, expected %A" c result expected
