let check (c: int) (s: string) (expected: string) : unit =
    let result = antiShuffle s
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
