let check (c: int) (x: int64) (radix: int64) (expected: string) : unit =
    let result = changeBase x radix
    if result <> expected then
        failwithf "case %d: changeBase %d %d returned %A, expected %A" c x radix result expected
